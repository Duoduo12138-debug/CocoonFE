package local.cocoon.pinyin

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.Immutable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

/**
 * 官方键盘色包的裁剪版，字段名与 Leg.m0 一一对应。
 *
 * 来源：y7.h0.D(Composer) -> new Leg.m0(...)
 *   c/d = 候选键上下描边（官方用两段渐变伪造拟物棱边）
 *   e   = 候选键常态底色
 *   h   = 候选键按下态底色
 *   i/j = 候选文字的双层描边色
 */
@Immutable
data class CocoonKeyboardColors(
    val c: Long,
    val d: Long,
    val e: Long,
    val h: Long,
    val i: Long,
    val j: Long,
)

/**
 * 官方键盘里原本就有的一条 LazyRow。
 *
 * 这段是把 qb.z.b(List, I, Z, ...) 的结构还原成源码：颜色/圆角/间距复用官方
 * Leg.m0，按压动效简化为 pressed 态；候选为空时整个 LazyRow 不进入组合，
 * 因此 clear() 后下一帧直接消失。
 */
@Composable
fun CocoonCandidateRail(
    candidates: List<String>,
    selectedIndex: Int,
    selecting: Boolean,
    colors: CocoonKeyboardColors,
    onPick: (String) -> Unit,
    modifier: Modifier = Modifier,
) {
    // 关键：直接 return，不留占位高度。
    if (candidates.isEmpty()) return

    LazyRow(
        modifier = modifier.fillMaxWidth(),
        horizontalArrangement = Arrangement.spacedBy(8.dp),
        verticalAlignment = Alignment.CenterVertically,
        contentPadding = PaddingValues(horizontal = 8.dp),
    ) {
        itemsIndexed(
            items = candidates,
            key = { index, word -> "$index:$word" },
        ) { index, word ->
            CocoonCandidateChip(
                text = word,
                selected = selecting && index == selectedIndex,
                colors = colors,
                onClick = { onPick(word) },
            )
        }
    }
}

@Composable
private fun CocoonCandidateChip(
    text: String,
    selected: Boolean,
    colors: CocoonKeyboardColors,
    onClick: () -> Unit,
) {
    val interaction = remember { MutableInteractionSource() }
    val pressed by interaction.collectIsPressedAsState()
    val shape = RoundedCornerShape(8.dp)

    Box(
        modifier = Modifier
            .width(40.dp)
            .height(36.dp)
            .clip(shape)
            // 官方：按下用 m0.h，常态用 m0.e
            .background(Color(if (pressed) colors.h else colors.e))
            // 官方：m0.c -> m0.d 的竖向渐变描边，模拟按键棱边
            .border(
                border = BorderStroke(
                    width = 1.dp,
                    brush = Brush.verticalGradient(
                        listOf(Color(colors.c), Color(colors.d)),
                    ),
                ),
                shape = shape,
            )
            .clickable(
                interactionSource = interaction,
                indication = null,
                onClick = onClick,
            ),
        contentAlignment = Alignment.Center,
    ) {
        Text(
            text = text,
            color = Color(if (selected) colors.i else colors.j),
            fontSize = 16.sp,
            fontWeight = FontWeight.Medium,
            textAlign = TextAlign.Center,
            maxLines = 1,
            overflow = TextOverflow.Ellipsis,
        )
    }
}

