{ pkgs, ... }:
{
  # Colima runs dockerd in a lightweight Lima VM (launchd agent, starts at login)
  # and sets DOCKER_HOST, so docker, compose, tilt and testcontainers just work.
  services.colima = {
    enable = true;
    profiles.default = {
      isActive = true;
      isService = true;
      setDockerHost = true;
      # Colima rewrites colima.yaml itself; merge these into a writable file
      # instead of a read-only link that keeps getting replaced.
      mutableSettings = true;
      settings = {
        # Colima ignores the whole file when runtime is unset (Config.Empty).
        runtime = "docker";
        cpu = 4;
        memory = 8;
        disk = 100; # can only grow once the VM exists
        vmType = "vz";
        rosetta = true;
        mountType = "virtiofs";
      };
    };
  };

  home.packages = with pkgs; [
    docker-client
    docker-compose
  ];

  programs.docker-cli = {
    enable = true;
    settings.cliPluginsExtraDirs = [ "${pkgs.docker-compose}/libexec/docker/cli-plugins" ];
  };
}
