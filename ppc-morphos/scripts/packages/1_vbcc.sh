#!/usr/bin/bash
#
set -e

echo -e "${CCPINK}${CCBOLD}\n---> Install vbcc ${CCEND}";
case "$(uname -m)" in
  aarch64|arm64) VBCC_ARCH=arm ;;
  *) VBCC_ARCH=x64 ;;
esac
curl --retry 5 --retry-delay 2 --retry-connrefused -fsSL "http://www.ibaug.de/vbcc/vbcc_linux_${VBCC_ARCH}.tar.gz" -o vbcc.tar.gz || exit $?; \
  tar xfz vbcc.tar.gz && \
  mkdir -p ${VBCC}/bin ${VBCC}/targets && \
  cp ./vbcc/bin/vbccppc ./vbcc/bin/vscppc ./vbcc/bin/vc ./vbcc/bin/vprof \
    ./vbcc/bin/vasmppc_std ./vbcc/bin/vlink \
    ${VBCC}/bin && \
  cp -r ./vbcc/config ${VBCC}/ && \
  cp -r ./vbcc/targets/ppc-morphos ${VBCC}/targets/ && \
  rm -rf vbcc vbcc.tar.gz
