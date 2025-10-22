FROM nvcr.io/nvidia/tensorflow:22.09-tf2-py3


USER root

WORKDIR /app

RUN apt-get update && apt-get install -y \
    && apt-get install -y git \
    build-essential \
    python3 \
    python3-pip \
    gcc \
    wget \
    ocl-icd-opencl-dev \
    opencl-headers \
    clinfo

RUN python3 -m pip install --upgrade pip

COPY requirements.txt ./
RUN pip install -r requirements.txt

# COPY . .
# CMD ["python3", "Code_Tennis/predict_video.py", "--save_weights_path=Code_Tennis/weights/model_tennis.h5", "--input_video_path=Code_Tennis/recorte_1.mp4", "--output_video_path='recorte_1_tracked.mp4'", "--n_classes=256"] 