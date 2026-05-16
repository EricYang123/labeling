FROM ubuntu:noble

RUN apt update && apt install -y curl python3 python3-pip git
WORKDIR /root/
RUN curl -O https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh  && \
    bash /root/Miniconda3-latest-Linux-x86_64.sh -b -p /opt/conda
WORKDIR /root/
ENV PATH="/opt/conda/bin:$PATH"
RUN conda tos accept --override-channels --channel https://repo.anaconda.com/pkgs/main && \
    conda tos accept --override-channels --channel https://repo.anaconda.com/pkgs/r
RUN conda create --name x-anylabeling-cu12 python=3.12 -y
ENV PATH="/opt/conda/envs/x-anylabeling-cu12/bin:$PATH"
RUN git clone https://github.com/CVHub520/X-AnyLabeling.git
WORKDIR /root/X-AnyLabeling/
RUN pip install -U uv && uv pip install --system -e ".[gpu]"
# RUN apt update && apt install -y libgl1 libglib2.0-0 libxcb-xinerama0 libxcb-cursor0 && \
#     libxkbcommon-x11-0 libfontconfig1 libegl1 libdbus-1-3 libxcb-icccm4 libxcb-image0 && \
#     libxcb-keysyms1 libxcb-randr0 libxcb-render-util0 libxcb-shape0
RUN apt update && apt install -y libgl1 libegl1 libglib2.0-0 libxcb-xinerama0 libxcb-cursor0 libxkbcommon-x11-0 libfontconfig1 \
    libdbus-1-3 libxcb-icccm4 libxcb-image0 libxcb-keysyms1 libxcb-randr0 libxcb-render-util0 libxcb-shape0
