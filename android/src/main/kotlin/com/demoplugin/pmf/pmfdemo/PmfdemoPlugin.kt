package com.demoplugin.pmf.pmfdemo

import android.app.Activity
import android.content.Context
import com.aditya.toastylibrary.ToastHelper
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

/** PmfdemoPlugin */
class PmfdemoPlugin :
    FlutterPlugin,
    MethodCallHandler,
    ActivityAware {
    // The MethodChannel that will the communication between Flutter and native Android
    //
    // This local reference serves to register the plugin with the Flutter Engine and unregister it
    // when the Flutter Engine is detached from the Activity
    private lateinit var channel: MethodChannel
    private var activity: Activity? = null
    private var context: Context? = null

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "pmfdemo")
        channel.setMethodCallHandler(this)
        context = flutterPluginBinding.applicationContext
    }

    override fun onMethodCall(
        call: MethodCall,
        result: Result
    ) {
        when (call.method) {
            "getPlatformVersion" -> {
                result.success("Android ${android.os.Build.VERSION.RELEASE}")
            }
            "showToast" -> {
                val message = call.argument<String>("message")
                val duration = call.argument<Int>("duration") ?: 0 // 0 = SHORT, 1 = LONG
                val type = call.argument<String>("type") ?: "normal" // normal, success, error, warning, info

                if (message == null) {
                    result.error("INVALID_ARGUMENT", "Message cannot be null", null)
                    return
                }

                val activityContext = activity ?: context
                if (activityContext == null) {
                    result.error("NO_CONTEXT", "Activity context is not available", null)
                    return
                }

                try {
                    // Use ToastHelper from the Toasty library
                    if (duration == 1) {
                        // Long duration toast
                        ToastHelper.showLong(activityContext, message)
                    } else {
                        // Short duration toast
                        ToastHelper.showShort(activityContext, message)
                    }
                    
                    result.success(null)
                } catch (e: Exception) {
                    result.error("TOAST_ERROR", "Failed to show toast: ${e.message}", null)
                }
            }
            else -> {
                result.notImplemented()
            }
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        context = null
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding.activity
    }

    override fun onDetachedFromActivityForConfigChanges() {
        activity = null
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        activity = binding.activity
    }

    override fun onDetachedFromActivity() {
        activity = null
    }
}
