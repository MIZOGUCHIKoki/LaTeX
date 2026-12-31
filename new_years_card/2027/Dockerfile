FROM --platform=linux/amd64 ubuntu:24.04

# パッケージのインストール中に質問が出ないようにする設定
ENV DEBIAN_FRONTEND=noninteractive

# NASM、リンカ(binutils)、デバッガ(gdb)、エディタなどをインストール
RUN apt-get update && apt-get install -y \
	nasm \
	binutils \
	gcc \
	gdb \
	make \
	vim \
	&& apt-get clean \
	&& rm -rf /var/lib/apt/lists/*

# コンテナ内の作業ディレクトリ
WORKDIR /workspace

# コンテナを起動し続けるためのコマンド
CMD ["/bin/bash"]
