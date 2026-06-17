import { media } from '@kit.MediaKit'
import { GlobalMusic } from '../models/globalMusic'
import { SongItemType } from '../pages/Find'
import { AppStorageV2 } from '@kit.ArkUI'

class AvPlayerManager {
  //播放器
  player: media.AVPlayer | null = null
  //共享播放数据
  currentSong: GlobalMusic = AppStorageV2.connect(GlobalMusic, 'SONG_KEY', () => new GlobalMusic())!

  //定义方法 创建播放器+监听播放器的状态
  async init() {
    if (!this.player) {
      this.player = await media.createAVPlayer()
    }

    this.player.on('stateChange', (state) => {
      if (state === 'initialized') {
        this.player?.prepare()
      } else if (state === 'prepared') {
        this.player?.play()
        this.currentSong.isPlay = true;
      } else if (state === 'completed') {
        this.onSongCompleted() // 在这里处理后续逻辑
      }
    })

    //时间变化
    this.player.on('durationUpdate', (duration) => {
      this.currentSong.duration = duration
    })
    this.player.on('timeUpdate', (time) => {
      this.currentSong.time = time
    })

  }

  onSongCompleted() {
    this.currentSong.isPlay = false

    if (this.currentSong.playMode === 1) {
      if (this.currentSong.playList.length === 0) {
        return
      }
      let random = Math.floor(Math.random() * this.currentSong.playList.length)
      // 避免连续播同一首
      if (this.currentSong.playList.length > 1) {
        while (random === this.currentSong.playIndex) {
          random = Math.floor(Math.random() * this.currentSong.playList.length)
        }
      }
      this.currentSong.playIndex = random
      this.changeSong()
    } else if (this.currentSong.playMode === 2) {
      // 单曲循环
      this.changeSong();
    } else {
      // 顺序播放
      this.nextPlay();
    }
  }

  //设置播放器
  // singPlay(song: SongItemType) {
  //   this.player!.url = song.url
  //   this.currentSong.img = song.img
  // }
  //设置播放资源
  sing(song: SongItemType) {
    if (this.isInList(song)) {
      if (this.currentSong.url === song.url) {
        this.player?.play();
        this.currentSong.isPlay = true;
      } else {
        this.currentSong.playIndex = this.currentSong.playList.findIndex(item => item.url === song.url)
        //切歌
        this.changeSong();
      }
    } else {
      //unshift方法将ele加到数组开头
      this.currentSong.playList.unshift(song);
      this.currentSong.playIndex = 0;
      // 切歌
      this.changeSong();
    }
  }

  //切歌
  async changeSong() {
    await this.player?.reset()
    this.currentSong.duration = 0
    this.currentSong.time = 0
    this.currentSong.img = this.currentSong.playList[this.currentSong.playIndex].img
    this.currentSong.name = this.currentSong.playList[this.currentSong.playIndex].name
    this.currentSong.author = this.currentSong.playList[this.currentSong.playIndex].author
    this.currentSong.url = this.currentSong.playList[this.currentSong.playIndex].url
    this.player!.url = this.currentSong.url
  }

  seekPlay(value: number) {
    this.player?.seek(value)
  }

  //暂停方法
  paused() {
    this.player?.pause();
    this.currentSong.isPlay = false;
  }

  //上一首
  prevPlay() {
    this.currentSong.playIndex--
    if ( // 去最前一首
      this.currentSong.playIndex < 0) {
      // 去最后一首
      this.currentSong.playIndex = this.currentSong.playList.length - 1
    }
    this.sing(this.currentSong.playList[this.currentSong.playIndex])
  }

  //下一首
  nextPlay() {
    this.currentSong.playIndex++
    if ( // 去最后一首
      this.currentSong.playIndex >= this.currentSong.playList.length) {
      // 去第一首
      this.currentSong.playIndex = 0
    }
    this.sing(this.currentSong.playList[this.currentSong.playIndex])
  }

  //是否在播放列表里
  isInList(song: SongItemType): boolean {
    for (let i = 0; i < this.currentSong.playList.length; i++) {
      if (this.currentSong.playList[i].url === song.url) {
        return true;
      }
    }
    return false;
  }
}

export const playerManager: AvPlayerManager = new AvPlayerManager()