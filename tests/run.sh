#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
# Keep each exercise isolated. Several laboratories reuse module names.
projects=(project_1 project_1_{1..9} project_2_4bin_bcd project_3_8bin_bcd project_4_traffic)
compile() {
    iverilog ${IVERILOG_FLAGS:-} -g2012 -Wall "$@"
}
for project in "${projects[@]}"; do
    compile -tnull "$project"/*.srcs/sources_1/new/*.v
done
echo "PASS  Elaboration   ${#projects[@]} independent RTL source sets"

simulate() {
    local top=$1
    shift
    compile -s "$top" -o "build/$top.vvp" "$@"
    vvp ${VVP_FLAGS:-} "build/$top.vvp"
}
simulate logic_tb tests/logic_tb.v project_1_{1..3}/*.srcs/sources_1/new/*.v \
    project_{2_4,3_8}bin_bcd/*.srcs/sources_1/new/*.v
simulate traffic_tb project_1/*.srcs/{sources_1,sim_1}/new/*.v
simulate tb_traffic_top project_4_traffic/*.srcs/{sources_1,sim_1}/new/*.v
echo "PASS  Regressions   all checks completed"
