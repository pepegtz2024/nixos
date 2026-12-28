{ pkgs, ... }: {
environment.systemPackages = with pkgs; [
distrobox
podman-compose
git
clamtk
ffmpeg-full
yt-dlp
gnome-disk-utility
python3
_7zip-zstd
btrbk
];
programs.kdeconnect.enable = true;
services.flatpak.packages = [
"com.vivaldi.Vivaldi"
"com.ranfdev.DistroShelf"
"com.vysp3r.ProtonPlus"
"org.musicbrainz.Picard"
"org.kde.kate"
"io.github.dzheremi2.lrcmake-gtk"
"org.kde.ark"
"org.kde.kalk"
];
}
