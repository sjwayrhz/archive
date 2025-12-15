#!/usr/bin/python3
# -*- coding: UTF-8 -*- 

import os
from datetime import datetime
import subprocess

if __name__ == "__main__":
    
    uri = os.getenv("uri")

    # 获取当前时间
    dt_now = datetime.now()
    date_time = dt_now.strftime("%Y-%m-%d_%H-%M-%S")

    # 下载youtube视频
    try:
        cmd = "yt-dlp_linux -k -f 'bv[height=1080]+ba' -o 'video' https://www.youtube.com/watch?v=%s" % uri
        output = subprocess.check_call(cmd , shell = True)
        print("下载的视频清晰度为1080P")
    except subprocess.CalledProcessError as e:
        cmd = "yt-dlp_linux -k -f 'bv[height=720]+ba' -o 'video' https://www.youtube.com/watch?v=%s" % uri
        output = subprocess.check_call(cmd , shell = True)
        print("下载的视频清晰度为720P")
    else:
        cmd = "yt-dlp_linux -k -f 18 -o 'video' https://www.youtube.com/watch?v=%s" % uri
        output = subprocess.check_call(cmd , shell = True)
    finally:
        os.system("mkdir content && mv video* content")    

    # 检测下载结果
    os.system("ls -lh content")    

    # 推送到docker hub
    os.system("mkdir ~/.docker && cp -f config.json ~/.docker && chmod 644 ~/.docker/config.json")
    docker_output = subprocess.call("docker login" ,shell=True)
    docker_output = subprocess.call("docker build -t sjwayrhz/yt-dlp:%s ." % date_time ,shell=True)
    docker_output = subprocess.call("docker images" ,shell=True)
    docker_output = subprocess.call("docker push sjwayrhz/yt-dlp:%s --quiet" % date_time ,shell=True)