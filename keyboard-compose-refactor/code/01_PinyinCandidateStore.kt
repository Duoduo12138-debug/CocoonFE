package local.cocoon.pinyin

import androidx.compose.runtime.MutableState
import androidx.compose.runtime.mutableStateOf

/**
 * 候选词的唯一状态源。
 *
 * 官方键盘本来就把 List<String> 当作候选条数据源：
 *   qb.z.l(..., suggestions: List<String>, ...)
 *     -> if (suggestions.isNotEmpty()) qb.z.b(...)   // 官方 LazyRow
 *
 * 所以这里不再持有任何 View。
 * IME 键盘（eg.a）与搜索页键盘（w8.g.a）都读同一个对象，
 * PinyinBridge / SearchBridge 只负责往这里 publish。
 */
object PinyinCandidateStore {

    /** 官方 qb.z.b(...) 的第一个参数。 */
    @JvmField
    val candidates: MutableState<List<String>> = mutableStateOf(emptyList())

    /** 官方候选条的高亮下标。 */
    @JvmField
    val selectedIndex: MutableState<Int> = mutableStateOf(0)

    /** 是否处于“R1/方向键选词”态；普通点按候选时为 false。 */
    @JvmField
    val selecting: MutableState<Boolean> = mutableStateOf(false)

    @JvmStatic
    fun publish(words: List<String>?, index: Int, selecting: Boolean) {
        candidates.value = if (words.isNullOrEmpty()) {
            emptyList()
        } else {
            ArrayList(words)
        }
        selectedIndex.value = index.coerceAtLeast(0)
        this.selecting.value = selecting
    }

    /**
     * 选词、onFinishInput、onFinishInputView、切字段统一走这里。
     * 直接写 emptyList()，不经过动画、不经过延迟调度。
     */
    @JvmStatic
    fun clear() {
        candidates.value = emptyList()
        selectedIndex.value = 0
        selecting.value = false
    }
}

