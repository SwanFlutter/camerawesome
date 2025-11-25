package io.apparence.camerawesome;

import androidx.annotation.NonNull;
import io.apparence.camerawesome.cameraX.CameraAwesomeX;
import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;

/**
 * CamerawesomePlugin
 * This plugin requires Android Lollipop version (21) as a minimum version in your Android's gradle build
 */
public class CamerawesomePlugin implements FlutterPlugin, ActivityAware {
    public static final String TAG = CamerawesomePlugin.class.getName();
    
    private CameraAwesomeX cameraAwesomeX;

    @Override
    public void onAttachedToEngine(@NonNull FlutterPluginBinding binding) {
        cameraAwesomeX = new CameraAwesomeX();
        cameraAwesomeX.onAttachedToEngine(binding);
    }

    @Override
    public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
        if (cameraAwesomeX != null) {
            cameraAwesomeX.onDetachedFromEngine(binding);
            cameraAwesomeX = null;
        }
    }

    @Override
    public void onAttachedToActivity(@NonNull ActivityPluginBinding binding) {
        if (cameraAwesomeX != null) {
            cameraAwesomeX.onAttachedToActivity(binding);
        }
    }

    @Override
    public void onDetachedFromActivityForConfigChanges() {
        if (cameraAwesomeX != null) {
            cameraAwesomeX.onDetachedFromActivityForConfigChanges();
        }
    }

    @Override
    public void onReattachedToActivityForConfigChanges(@NonNull ActivityPluginBinding binding) {
        if (cameraAwesomeX != null) {
            cameraAwesomeX.onReattachedToActivityForConfigChanges(binding);
        }
    }

    @Override
    public void onDetachedFromActivity() {
        if (cameraAwesomeX != null) {
            cameraAwesomeX.onDetachedFromActivity();
        }
    }
}
