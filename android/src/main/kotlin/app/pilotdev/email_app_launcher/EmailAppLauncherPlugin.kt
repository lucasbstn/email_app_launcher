package app.pilotdev.email_app_launcher

import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.pm.ResolveInfo
import android.net.Uri
import android.os.Build
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

/** EmailAppLauncherPlugin */
class EmailAppLauncherPlugin :
    FlutterPlugin,
    MethodCallHandler {
    private lateinit var channel: MethodChannel
    private lateinit var context: Context

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        context = flutterPluginBinding.applicationContext
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "email_app_launcher")
        channel.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    override fun onMethodCall(
        call: MethodCall,
        result: Result
    ) {
        when (call.method) {
            "getMailApps" -> result.success(getMailApps())
            "openMailApp" -> {
                val id = call.argument<String>("id")
                if (id == null) {
                    result.error("invalid_args", "Missing 'id' argument", null)
                } else {
                    result.success(openMailApp(id))
                }
            }
            else -> result.notImplemented()
        }
    }

    private fun queryActivities(intent: Intent): List<ResolveInfo> {
        val pm = context.packageManager
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            pm.queryIntentActivities(intent, PackageManager.ResolveInfoFlags.of(0))
        } else {
            @Suppress("DEPRECATION")
            pm.queryIntentActivities(intent, 0)
        }
    }

    private fun getMailApps(): List<Map<String, String>> {
        val pm = context.packageManager
        val emailAppsIntent =
            Intent.makeMainSelectorActivity(Intent.ACTION_MAIN, Intent.CATEGORY_APP_EMAIL)
        val mailtoIntent = Intent(Intent.ACTION_SENDTO, Uri.parse("mailto:"))

        // Some clients only declare one of the two intents, so query both and
        // deduplicate by package name.
        val byPackage = LinkedHashMap<String, Map<String, String>>()
        for (info in queryActivities(emailAppsIntent) + queryActivities(mailtoIntent)) {
            val packageName = info.activityInfo.packageName
            byPackage.getOrPut(packageName) {
                mapOf(
                    "name" to info.loadLabel(pm).toString(),
                    "id" to packageName
                )
            }
        }
        return byPackage.values.toList()
    }

    private fun openMailApp(packageName: String): Boolean {
        val launchIntent =
            context.packageManager.getLaunchIntentForPackage(packageName)
                ?: Intent
                    .makeMainSelectorActivity(Intent.ACTION_MAIN, Intent.CATEGORY_APP_EMAIL)
                    .setPackage(packageName)
        return try {
            launchIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            context.startActivity(launchIntent)
            true
        } catch (e: Exception) {
            false
        }
    }
}
