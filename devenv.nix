# Testbed fixture for remoter-agent validation
# (docs/specs/remoter-agent-tasks.md PoC-6).
#
# Deliberately tiny but realistic: a Python function + tests, `just` check
# targets, one postgres service whose port derives from
# REMOTER_AGENT_PORT_BASE (spec §5.8) so parallel ticket worktrees of this
# project never fight over a hardcoded port.

{ pkgs, ... }:

let
  # The daemon allocates each run a 50-port block and passes its base in this
  # env var; humans running the testbed by hand get the default block.
  portBaseEnv = builtins.getEnv "REMOTER_AGENT_PORT_BASE";
  portBase = if portBaseEnv == "" then 24000 else builtins.fromJSON portBaseEnv;
in
{
  packages = [
    (pkgs.python312.withPackages (ps: [ ps.pytest ]))
    pkgs.just
    pkgs.ruff
  ];

  # The single service proving the port contract: base + 1 (§5.8).
  # listen_addresses: TCP on loopback — devenv's default is unix-socket-only,
  # which would defeat the port-conflict point of the contract.
  services.postgres = {
    enable = true;
    port = portBase + 1;
    listen_addresses = "127.0.0.1";
    initialDatabases = [ { name = "testbed"; } ];
  };
}
