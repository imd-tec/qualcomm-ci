#!/bin/bash
#=============================================================================================================================================================================
#title: setup-yocto-environment.sh
#description:   sets up yocto build environment
#               Additionally sets up shared download and sstate cache directories inside the container for development builds.
#=============================================================================================================================================================================

echo "Setting up Yocto build environment..."
cd "${QCOM_ROOT_DIR}/LE.PRODUCT.2.1.r1/apps_proc" || { echo "ERROR: Failed to change directory to ${QCOM_ROOT_DIR}/LE.PRODUCT.2.1.r1/apps_proc"; exit 1; }
pyenv global "$PYENV"
export MACHINE=$MACHINE
export DISTRO=$DISTRO
source poky/qti-conf/set_bb_env.sh

export BB_ENV_PASSTHROUGH_ADDITIONS="${BB_ENV_PASSTHROUGH_ADDITIONS} QCOM_ROOT_DIR"

# For development builds we use our local cache to make the build faster
# Note that we cannot use BB_ENV_PASSTHROUGH_ADDITIONS to pass in the cache directories
# as this variable is overrided by the bitbake conf files auto.conf and local.conf
# As a workaround, we simply override the variables for the cache directories in the conf file itself
if [ "${BUILD_VERSION}" = "development" ]; then
    echo "Appending CI cache paths to conf/auto.conf..."    
cat >> conf/auto.conf <<EOF
DL_DIR = "/home/dev/yocto/downloads"
SSTATE_DIR = "/home/dev/yocto/sstate-cache"
EOF
fi

echo "Yocto environment setup completed"
