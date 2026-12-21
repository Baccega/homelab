{
    network = {
        publicDomain = "baccegasandro.dev";
        dns = [ "1.1.1.1" "8.8.8.8" ];
        vlans = {
            admin = {
                id = 1;
                subnet = "192.168.1.0/24";
                gateway = "192.168.1.1";
                dhcpRange = { start = "192.168.1.100"; end = "192.168.1.191"; };
            };
            servers = {
                id = 20;
                subnet = "192.168.20.0/24";
                gateway = "192.168.20.1";
                dhcpRange = { start = "192.168.20.100"; end = "192.168.20.191"; };
            };
            iot = {
                id = 30;
                subnet = "192.168.30.0/24";
                gateway = "192.168.30.1";
                dhcpRange = { start = "192.168.30.100"; end = "192.168.30.191"; };
            };
            home = {
                id = 40;
                subnet = "192.168.40.0/24";
                gateway = "192.168.40.1";
                dhcpRange = { start = "192.168.40.100"; end = "192.168.40.191"; };
            };
        };
    };
    mountPoints = {
        configurations = {
            path = "/mnt/configurations";
            name = "configurations";
        };
        movies = {
            path = "/mnt/movies";
            name = "movies";
        };
        tv_shows = {
            path = "/mnt/tv_shows";
            name = "tv_shows";
        };
        downloads = {
            path = "/mnt/downloads";
            name = "downloads";
        };
        videocassette = {
            path = "/mnt/videocassette";
            name = "videocassette";
        };
        books = {
            path = "/mnt/books";
            name = "books";
        };
        manga = {
            path = "/mnt/manga";
            name = "manga";
        };
        roms = {
            path = "/mnt/roms";
            name = "roms";
        };
    };
    hosts = {
        zero = {
            hostname = "zero";
        };
        laika = {
            hostname = "laika";
            ip = "192.168.20.2";
        };
        hachiko = {
            hostname = "hachiko";
            ip = "192.168.20.3";
            tailscaleIp = "100.75.171.100";
        };
        max = {
            hostname = "max";
            ip = "192.168.20.4";
            tailscaleIp = "100.80.73.118";
            lanInterface = "eno1";
            bridge = "br0";
            networkStack = {
                name = "max-network-stack";
                ipRange = "192.168.20.192/26";
            };
        };
        # Gaming VM on Max 
        bolt = {
            hostname = "bolt";
            ip = "192.168.20.50";
            tailscaleIp = "100.83.85.14";
            mac = "52:54:00:b0:17:50";
            memoryGiB = 16;
            diskGiB = 256;
            vcpus = 8;
            gpu = {
                video = {
                    address = "0000:05:00.0";
                    id = "10de:1c82"; # GP107 GeForce GTX 1050 Ti
                };
                audio = {
                    address = "0000:05:00.1";
                    id = "10de:0fb9"; # GP107HD Audio
                };
            };
        };
        nemo = {
            hostname = "nemo";
            ip = "192.168.1.1";
            tailscaleIp = "100.123.84.3";
            wanInterface = "enp1s0";
            lanInterface = "enp2s0";
        };
    };
    ssh_keys = {
        pongo = "ecdsa-sha2-nistp521 AAAAE2VjZHNhLXNoYTItbmlzdHA1MjEAAAAIbmlzdHA1MjEAAACFBAHjZD18KxdxjrFiWQm54dP4vDRbZLtMI3C+Pf9LUdHIjjbeAF3AJ3CgQxaA/R1Nao6QmnxrtRp9ljAwrvMhGIK0XgC9rEUcIpNGZH7SB6IYfWreWjITQxyIKgBJuwhR7dTvdaEyINPjLunJtQUJtpCdHio8CAc28aBY6JxUh0dyaUVY0w== pongo";
    };
    users = {
        sandro = {
            uid = 1000;
            name = "sandro";
            home = "/home/sandro";
        };
        alfred = {
            uid = 1050;
            name = "alfred";
        };
    };
    groups = {
        users = 100;
    };
    services = {
        forwardProxy = {
            ip = "192.168.20.200";
            port = 1080;
            exposure = "lan";
            monitoring = {
                enable = true;
                name = "Forward Proxy";
                tag = "Main Network - Core";
                type = "port";
            };
        };
        plex = {
            ip = "192.168.20.201";
            port = 32400;
            relayPort = 32401;
            subdomain = "plex";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
                path = "/identity";
            };
        };
        qbittorrent = {
            ip = "192.168.20.202";
            port = 8080;
            torrentPort = 6881;
            subdomain = "torrent";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        sabnzbd = {
            ip = "192.168.20.203";
            port = 8080;
            subdomain = "sabnzbd";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        sonarr = {
            ip = "192.168.20.204";
            port = 8989;
            subdomain = "sonarr";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        radarr = {
            ip = "192.168.20.205";
            port = 7878;
            subdomain = "radarr";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        prowlarr = {
            ip = "192.168.20.206";
            port = 9696;
            subdomain = "prowlarr";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        homeAssistant = {
            ip = "192.168.20.207";
            port = 8123;
            subdomain = "homeassistant";
            aliases = [ "homeassistant-app" ];
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        codeServer = {
            ip = "192.168.20.208";
            port = 8443;
            subdomain = "code";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        n8n = {
            ip = "192.168.20.209";
            port = 5678;
            subdomain = "n8n";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        # cloudflared = {
        #     ip = "192.168.20.210";
        # };
        uptimeKuma = {
            ip = "192.168.20.211";
            port = 3001;
            subdomain = "uptime";
            exposure = "internet";
        };
        esphome = {
            ip = "192.168.20.212";
            port = 6052;
            subdomain = "esphome";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        seer = {
            ip = "192.168.20.213";
            port = 5055;
            # subdomain = "seer";
            exposure = "lan";
        };
        chaptarr = {
            ip = "192.168.20.214";
            port = 8789;
            subdomain = "books";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        suwayomi = {
            ip = "192.168.20.215";
            port = 4567;
            subdomain = "manga";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        komga = {
            ip = "192.168.20.216";
            port = 25600;
            subdomain = "komga";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        beszel = {
            ip = "192.168.20.217";
            port = 8090;
            agentPort = 45876;
            subdomain = "beszel";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Core";
            };
        };
        paperless = {
            ip = "192.168.20.218";
            port = 8000;
            subdomain = "paperless";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        paperlessGotenberg = {
            ip = "192.168.20.219";
            port = 3000;
            exposure = "lan";
        };
        paperlessTika = {
            ip = "192.168.20.220";
            port = 9998;
            exposure = "lan";
        };
        paperlessGpt = {
            ip = "192.168.20.221";
            port = 8080;
            exposure = "lan";
        };
        ollama = {
            ip = "192.168.20.222";
            port = 11434;
            exposure = "lan";
        };
        openWebui = {
            ip = "192.168.20.223";
            port = 8080;
            subdomain = "ai";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        postgres = {
            ip = "192.168.20.224";
            port = 5432;
            exposure = "lan";
        };
        redis = {
            ip = "192.168.20.225";
            port = 6379;
            exposure = "lan";
        };
        speedtest = {
            ip = "192.168.20.226";
            port = 3000;
            subdomain = "speedtest";
            exposure = "lan";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        couchdb = {
            ip = "192.168.20.227";
            port = 5984;
            subdomain = "obsidian";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
                path = "/_up";
            };
        };
        opengym = {
            ip = "192.168.20.228";
            port = 8080;
            subdomain = "opengym";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        opengymApi = {
            ip = "192.168.20.229";
            port = 3000;
            exposure = "lan";
        };
        autokuma = {
            ip = "192.168.20.230";
            exposure = "lan";
        };
        flaresolverr = {
            ip = "192.168.20.231";
            port = 8191;
            exposure = "lan";
            monitoring = {
                enable = true;
                name = "FlareSolverr";
                tag = "Main Network - Service";
                type = "port";
            };
        };
        sunshine = {
            ip = "192.168.20.50";   # Bolt VM
            exposure = "lan";
            httpsPort = 47984;
            httpPort = 47989;
            webUiPort = 47990;
            rtspPort = 48010;
            videoPort = 47998;
            controlPort = 47999;
            audioPort = 48000;
            micPort = 48002;
        };
        forgejo = {
            ip = "192.168.20.232";
            port = 3000;
            sshPort = 2222;
            subdomain = "git";
            exposure = "internet";
            monitoring = {
                enable = true;
                tag = "Main Network - Service";
            };
        };
        immich = {
            ip = "192.168.20.233";
            port = 2283;
            subdomain = "photos";
            exposure = "internet";
        };
        immichMachineLearning = {
            ip = "192.168.20.234";
            port = 3003;
            exposure = "lan";
        };
    };
    networkGear = {
        switch1 = {
            ip = "192.168.1.2";
        };
        ap1 = {
            ip = "192.168.1.3";
        };
    };
    iotDevices = {
        smart-switch-1 = {
            ip = "192.168.30.2";
        };
        smart-switch-2 = {
            ip = "192.168.30.3";
        };
        smart-switch-3 = {
            ip = "192.168.30.4";
        };
        smart-switch-4 = {
            ip = "192.168.30.5";
        };
    };
}
