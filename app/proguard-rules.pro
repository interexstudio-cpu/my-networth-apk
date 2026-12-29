# Keep JS bridge methods if minifyEnabled is turned on later
-keepclassmembers class com.samsulmuarif.mynetworth.MainActivity$AndroidBridge {
    @android.webkit.JavascriptInterface <methods>;
}
