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
  cp -r ./vbcc/targets/ppc-amigaos ${VBCC}/targets/ && \
  rm -rf vbcc vbcc.tar.gz

# echo -e "${CCPINK}${CCBOLD}\n---> Install vbcc ${CCEND}";
# curl --retry 5 --retry-delay 2 --retry-connrefused -fsSL "http://phoenix.owl.de/tags/vbcc0_9hP3.tar.gz" -o vbcc.tar.gz || exit $?;
# tar xfz vbcc.tar.gz;
# mkdir -p ./vbcc/bin;
# yes '' | make -C ./vbcc TARGET=ppc;
# make -C ./vbcc TARGET=ppc bin/vscppc;
# cp ./vbcc/bin/vbcc* ./vbcc/bin/vscppc ./vbcc/bin/vc ./vbcc/bin/vprof /opt/vbcc/bin;
# rm -rf vbcc vbcc.tar.gz;

# echo -e "${CCPINK}${CCBOLD}\n---> Install vbcc targets ${CCEND}";
# curl --retry 5 --retry-delay 2 --retry-connrefused -fsSL "http://server.owl.de/~frank/vbcc/2022-05-22/vbcc_target_ppc-amigaos.lha" -o vbcc_target_ppc-amigaos.lha || exit $?;
# curl --retry 5 --retry-delay 2 --retry-connrefused -fsSL "http://server.owl.de/~frank/vbcc/2022-05-22/vbcc_unix_config.tar.gz" -o vbcc_unix_config.tar.gz || exit $?;
# lha -xfq2 vbcc_target_ppc-amigaos.lha;
# tar xfz vbcc_unix_config.tar.gz;
# mv config $VBCC/;
# mv vbcc_target_ppc-amigaos/targets $VBCC/;
# rm -rf vbcc_target_ppc-amigaos vbcc_target_ppc-amigaos.lha vbcc_unix_config.tar.gz config;
