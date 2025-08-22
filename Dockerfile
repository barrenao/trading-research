FROM quay.io/jupyter/scipy-notebook:latest
USER root    
RUN apt-get update && apt-get install -y --no-install-recommends \
    libgl1 libglib2.0-0 ffmpeg && rm -rf /var/lib/apt/lists/*

COPY ./start-with-token.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/start-with-token.sh
USER $NB_UID
RUN pip install --no-cache-dir \
    pandas polars pyarrow duckdb \
    matplotlib scikit-learn \
    jupyterlab-code-formatter
RUN pip install --no-cache-dir \
    "torch==2.4.*" "torchvision==0.19.*" "torchaudio==2.4.*" \
    --index-url https://download.pytorch.org/whl/cu121
RUN pip install --no-cache-dir "opencv-python-headless==4.10.*"
CMD ["/usr/local/bin/start-with-token.sh"]