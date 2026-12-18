# Base image
FROM python:3.12-slim-bookworm

# Working directory
WORKDIR /workspace

# System dependencies for FSL
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    ca-certificates \
    curl \
    file \
    dc \
    tar \
    bzip2 \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

# Python runtime settings
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PIP_DISABLE_PIP_VERSION_CHECK=1
ENV PYTHONPATH="/workspace/shared/src:/workspace/projects/project-01-fmri-quality-assessment/src:/workspace/projects/project-02/src:/workspace/projects/project-03/src"

# FSL configuration
ENV FSLDIR=/usr/local/fsl
ENV PATH="${FSLDIR}/bin:${PATH}"
ENV FSLOUTPUTTYPE=NIFTI_GZ

# Install Python dependencies
COPY environment/requirements.txt /tmp/requirements.txt
RUN python -m pip install --no-cache-dir -r /tmp/requirements.txt

# Install FSL
RUN curl -fsSL \
    https://fsl.fmrib.ox.ac.uk/fsldownloads/fslconda/releases/fslinstaller.py \
    -o /tmp/fslinstaller.py \
    && python /tmp/fslinstaller.py \
        -d ${FSLDIR} \
        -V 6.0.7.24 \
    && rm /tmp/fslinstaller.py

# JupyterLab port
EXPOSE 8888

# Start JupyterLab with FSL environment
CMD ["bash", "-lc", "source ${FSLDIR}/etc/fslconf/fsl.sh && exec jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --allow-root"]
