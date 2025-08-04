FROM ubuntu:20.04

# Set up constants.
ENV DEBIAN_FRONTEND=noninteractive
ENV STEAMCMD_DIR=/home/kf2/Steam
ENV KF2_DIR=/home/kf2/KF2Server
ENV KF2_SCRIPT_PATH=/home/kf2/start.sh

# Create a user for the server
RUN useradd -m kf2

# Install dependencies.
RUN dpkg --add-architecture i386 && \
	apt-get update && apt-get install -y \
	lib32gcc-s1 \
	libc6:i386 \
	libncurses5:i386 \
	libstdc++6:i386 \
	curl \
	ca-certificates \
	unzip \
	wget \
	tar \
	bzip2 \
	&& rm -rf /var/lib/apt/lists/*

USER kf2

# Create necessary directories and fix permissions
RUN mkdir -p $STEAMCMD_DIR $KF2_DIR

# Copy the start script
COPY --chown=kf2:kf2 start.sh $KF2_SCRIPT_PATH
RUN chmod +x $KF2_SCRIPT_PATH


# Install SteamCMD
RUN cd $STEAMCMD_DIR && \
	wget https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz && \
	tar -xvzf steamcmd_linux.tar.gz && \
	rm steamcmd_linux.tar.gz

# Install Killing Floor 2 dedicated server
WORKDIR /home/kf2
RUN $STEAMCMD_DIR/steamcmd.sh \
	+force_install_dir $KF2_DIR \
	+login anonymous \
	+app_update 232130 validate \
	+quit


# Expose relevant ports
EXPOSE 7777/udp 27015/udp 8080

# Start the server
CMD $KF2_SCRIPT_PATH
