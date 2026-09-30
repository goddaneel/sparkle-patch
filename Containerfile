### FROM
FROM registry.fedoraproject.org/fedora-minimal:latest



### USER
USER root



### RUN
## dnf
# config
RUN dnf upgrade --refresh -y
RUN dnf install -y 'dnf5-command(config-manager)'
RUN dnf config-manager setopt fedora.mirrorlist='https://mirrors.cernet.edu.cn/api/rpm/mirrorlist/fedora/releases/$releasever/Everything/$basearch/os/'
RUN dnf config-manager setopt fedora.metalink=''
RUN dnf config-manager setopt updates.mirrorlist='https://mirrors.cernet.edu.cn/api/rpm/mirrorlist/fedora/updates/$releasever/Everything/$basearch/'
RUN dnf config-manager setopt updates.metalink=''

# update
RUN dnf upgrade --refresh -y

# install
RUN dnf install -y 'git'
RUN dnf install -y 'just'
RUN dnf install -y 'flatpak-builder'
RUN dnf install -y 'shasum'
RUN dnf install -y 'xmlstarlet'

# clean
RUN dnf autoremove -y
RUN dnf clean all -y


## flatpak
# remote
RUN flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
RUN flatpak remote-modify flathub --url=https://mirrors.cernet.edu.cn/flathub

# update
RUN flatpak update -y

# install
RUN flatpak install -y "org.freedesktop.Sdk//26.08"
RUN flatpak install -y "org.freedesktop.Platform//26.08"
#RUN flatpak install -y "org.gnome.Sdk//50"
#RUN flatpak install -y "org.gnome.Platform//50"

# clean
RUN flatpak uninstall --system --unused --delete-data -y