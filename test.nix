{ config, pkgs, ... }:
{

    # borg blair
    #----------------------------------------

    systemd.timers."test_tar" = {
	wantedBy = [ "timers.target" ];
	timerConfig = {
	    OnCalendar = "*-*-*  *:50:00";
	    Persistent = "true";
	    Unit = "test_tar.service";
	};
    };

    systemd.services."test_tar" = {
	serviceConfig = {
	    Type = "simple";
	    User = "root";
	};

	path = with pkgs; [ 
	    bash
	    gnutar
	    xz
	];
	script = ''
	    bash /home/blair/Desktop/test/compact.sh
	    '';
    };

}

