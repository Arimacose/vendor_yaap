
#
# Copyright (C) 2020 Raphielscape LLC. and Haruka LLC.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Flipendo is installed to system_ext and is a core domain.  Adding it through
# BOARD_SEPOLICY_DIRS classifies its seapp_contexts as vendor policy on current
# Android releases, where assigning coredomain is forbidden.
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
	hardware/google/pixel-sepolicy/flipendo

# TurboAdapter is installed to product.  Keep its public/private policy in the
# matching product policy and expose only the HAL-facing rules to vendor.
PRODUCT_PUBLIC_SEPOLICY_DIRS += \
	hardware/google/pixel-sepolicy/turbo_adapter/public

PRODUCT_PRIVATE_SEPOLICY_DIRS += \
	hardware/google/pixel-sepolicy/turbo_adapter/private

# turbo_adapter/vendor is specific to Pixel devices that publish the Google
# Battery HAL.  Other devices still use the product-side Power and PowerStats
# clients above without importing an unavailable hal_googlebattery_service.
