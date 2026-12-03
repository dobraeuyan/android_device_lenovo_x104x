$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

$(call inherit-product, device/qcom/msm8909-common/ril.mk)
$(call inherit-product, vendor/qcom/msm8909-common/msm8909-ril-vendor.mk)

$(call inherit-product, device/lenovo/x104f/x104f.mk)

$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_PACKAGES += \
    Msm8909OverlayLteData \
    Msm8909OverlayLteSystemUI

PRODUCT_COPY_FILES += \
    vendor/lenovo/x104f/proprietary/vendor/lib/libtime_genoff.so:$(TARGET_COPY_OUT_VENDOR)/lib/libtime_genoff.so

PRODUCT_CHARACTERISTICS := tablet

PRODUCT_GMS_CLIENTID_BASE := android-lenovo
PRODUCT_NAME := lineage_x104x
PRODUCT_DEVICE := x104x
PRODUCT_BRAND := lenovo
PRODUCT_MANUFACTURER := Lenovo
PRODUCT_MODEL := Lenovo Tab E10 LTE

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="hq_msm8909-user 8.1.0 OPM1.171019.026 1986 release-keys"

BUILD_FINGERPRINT := Lenovo/LenovoTB-X104X/X104X:8.1.0/OPM1.171019.026/024_191218_ROW:user/release-keys
