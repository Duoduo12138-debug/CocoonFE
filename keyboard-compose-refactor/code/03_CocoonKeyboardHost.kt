package local.cocoon.pinyin

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.ui.Modifier
import rip.moth.cocoonshell.ui.keyboard.CocoonInputMethodService

/**
 * 官方 qb.z.l 的等价结构：候选条是键盘内部的一行，不是宿主外面另加的一行。
 *
 * `keyboardGrid()` 只包含按键区（原 qb.z.l 里 14782 行之后的 KeyGrid），
 * 不包含 qb.z.b。这样全键盘只有一条 LazyRow。
 */
@Composable
fun CocoonKeyboard(
    colors: CocoonKeyboardColors,
    suggestions: List<String>,
    selectedIndex: Int,
    selecting: Boolean,
    onSuggestion: (String) -> Unit,
    keyboardGrid: @Composable () -> Unit,
) {
    Column(Modifier.fillMaxWidth()) {
        if (suggestions.isNotEmpty()) {
            CocoonCandidateRail(
                candidates = suggestions,
                selectedIndex = selectedIndex,
                selecting = selecting,
                colors = colors,
                onPick = onSuggestion,
            )
        }
        keyboardGrid()
    }
}

/**
 * 宿主只做一件事：把 PinyinCandidateStore 的三个状态喂给 CocoonKeyboard。
 * 不再创建任何 Android View，也不再包一层 ScrollView。
 */
@Composable
fun CocoonKeyboardHost(
    service: CocoonInputMethodService,
    colors: CocoonKeyboardColors,
    keyboardGrid: @Composable () -> Unit,
) {
    val candidates = PinyinCandidateStore.candidates.value
    val selectedIndex = PinyinCandidateStore.selectedIndex.value
    val selecting = PinyinCandidateStore.selecting.value

    DisposableEffect(service) {
        onDispose { PinyinCandidateStore.clear() }
    }

    CocoonKeyboard(
        colors = colors,
        suggestions = candidates,
        selectedIndex = selectedIndex,
        selecting = selecting,
        onSuggestion = { word ->
            if (!PinyinBridge.override(service, word)) {
                service.currentInputConnection?.commitText(word, 1)
            }
            PinyinCandidateStore.clear()
        },
        keyboardGrid = keyboardGrid,
    )
}
