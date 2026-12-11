package com.example.flutter_naver_login_example

import io.flutter.embedding.android.FlutterActivity
import android.content.pm.ApplicationInfo

class MainActivity : FlutterActivity() {
    // Debug-only test credentials arrive at launch, never from source files.
    override fun getDartEntrypointArgs(): List<String>? {
        if (applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE == 0) return null
        val clientId = intent.getStringExtra("test_client_id")
        val clientSecret = intent.getStringExtra("test_client_secret")
        intent.removeExtra("test_client_id")
        intent.removeExtra("test_client_secret")
        return if (clientId != null && clientSecret != null) listOf(clientId, clientSecret) else null
    }
}
