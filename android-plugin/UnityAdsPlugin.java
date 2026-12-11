package com.citenouvelle.jeu;

import android.app.Activity;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import com.unity3d.ads.IUnityAdsInitializationListener;
import com.unity3d.ads.IUnityAdsLoadListener;
import com.unity3d.ads.IUnityAdsShowListener;
import com.unity3d.ads.UnityAds;
import com.unity3d.ads.UnityAdsShowOptions;

/** Native bridge for the Unity Ads SDK used by Cité Nouvelle. */
@CapacitorPlugin(name = "UnityAds")
public class UnityAdsPlugin extends Plugin {
    @PluginMethod
    public void init(final PluginCall call) {
        final String gameId = call.getString("gameId");
        final boolean test = call.getBoolean("test", true);
        if (gameId == null || gameId.isEmpty()) {
            call.reject("gameId manquant");
            return;
        }
        if (UnityAds.isInitialized()) {
            JSObject result = new JSObject();
            result.put("ok", true);
            call.resolve(result);
            return;
        }
        UnityAds.initialize(getContext().getApplicationContext(), gameId, test,
            new IUnityAdsInitializationListener() {
                @Override public void onInitializationComplete() {
                    JSObject result = new JSObject();
                    result.put("ok", true);
                    call.resolve(result);
                }
                @Override public void onInitializationFailed(UnityAds.UnityAdsInitializationError error, String message) {
                    call.reject("Unity Ads init: " + message);
                }
            });
    }

    @PluginMethod
    public void showAd(final PluginCall call) {
        final String placement = call.getString("placement");
        if (placement == null || placement.isEmpty()) {
            call.reject("placement manquant");
            return;
        }
        UnityAds.load(placement, new IUnityAdsLoadListener() {
            @Override public void onUnityAdsAdLoaded(final String placementId) {
                final Activity activity = getActivity();
                if (activity == null) {
                    call.reject("activité Android indisponible");
                    return;
                }
                activity.runOnUiThread(() -> UnityAds.show(activity, placementId,
                    new UnityAdsShowOptions(), new IUnityAdsShowListener() {
                        @Override public void onUnityAdsShowFailure(String id, UnityAds.UnityAdsShowError error, String message) {
                            call.reject("Unity Ads show: " + message);
                        }
                        @Override public void onUnityAdsShowStart(String id) {}
                        @Override public void onUnityAdsShowClick(String id) {}
                        @Override public void onUnityAdsShowComplete(String id, UnityAds.UnityAdsShowCompletionState state) {
                            JSObject result = new JSObject();
                            result.put("completed", state == UnityAds.UnityAdsShowCompletionState.COMPLETED);
                            call.resolve(result);
                        }
                    }));
            }
            @Override public void onUnityAdsFailedToLoad(String id, UnityAds.UnityAdsLoadError error, String message) {
                call.reject("Unity Ads load: " + message);
            }
        });
    }
}
