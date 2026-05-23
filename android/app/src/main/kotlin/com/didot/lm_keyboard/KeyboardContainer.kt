package com.didot.lm_keyboard

import android.content.Context
import android.util.AttributeSet
import android.widget.FrameLayout

/**
 * A FrameLayout that sizes the Flutter keyboard to a reasonable proportion
 * of the screen, ensuring the FlutterView gets a non-zero height in IME context.
 */
class KeyboardContainer @JvmOverloads constructor(
    context: Context,
    attrs: AttributeSet? = null
) : FrameLayout(context, attrs) {

    override fun onMeasure(widthMeasureSpec: Int, heightMeasureSpec: Int) {
        val width = MeasureSpec.getSize(widthMeasureSpec)
        val density = resources.displayMetrics.density
        val screenHeight = resources.displayMetrics.heightPixels

        // Keyboard height: 35% of screen height, bounded between 180dp and 280dp
        val minHeight = (180 * density).toInt()
        val maxHeight = (280 * density).toInt()
        val preferredHeight = (screenHeight * 0.35).toInt()
        val height = preferredHeight.coerceIn(minHeight, maxHeight)

        super.onMeasure(
            MeasureSpec.makeMeasureSpec(width, MeasureSpec.EXACTLY),
            MeasureSpec.makeMeasureSpec(height, MeasureSpec.EXACTLY)
        )
    }
}
