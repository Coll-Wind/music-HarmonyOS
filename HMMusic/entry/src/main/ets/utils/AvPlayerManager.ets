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
  paused(){
    this.player?.pause();
    this.currentSong.isPlay = false;
  }

  //上一首
  prevPlay() {
    this.currentSong.playIndex--
    if (// 去最前一首
      this.currentSong.playIndex < 0) {
      // 去最后一首
      this.currentSong.playIndex = this.currentSong.playList.length - 1
    }
    this.sing(this.currentSong.playList[this.currentSong.playIndex])
  }

  //下一首
  nextPlay() {
    this.currentSong.playIndex++
    if (// 去最后一首
      this.currentSong.playIndex >= this.currentSong.playList.length) {
      // 去第一首
      this.currentSong.playIndex = 0
    }
    this.sing(this.currentSong.playList[this.currentSong.playIndex])
  }

  // 添加到下一首播放：在当前歌曲后面插入，不中断当前播放
  playNext(song: SongItemType) {
    const list = this.currentSong.playList;

    // 如果歌曲已在列表中，先从原位置移除
    const existingIndex = list.findIndex(item => item.url === song.url);
    if (existingIndex !== -1) {
      list.splice(existingIndex, 1);
      // 如果移除的位置在当前播放位置之前，playIndex 需要减一
      if (existingIndex < this.currentSong.playIndex) {
        this.currentSong.playIndex--;
      }
      // 如果移除的正是当前正在播放的歌曲之后的那首，调整后插入位置不变
      if (existingIndex === this.currentSong.playIndex + 1) {
        // 已移除，直接在 playIndex+1 处插入即可
      }
    }

    // 插入到当前歌曲的下一位置
    list.splice(this.currentSong.playIndex + 1, 0, song);
  }

  // 从播放列表中移除指定歌曲
  removeFromList(index: number) {
    if (index < 0 || index >= this.currentSong.playList.length) {
      return;
    }
    this.currentSong.playList.splice(index, 1);
    // 调整当前播放位置
    if (index < this.currentSong.playIndex) {
      this.currentSong.playIndex--;
    } else if (index === this.currentSong.playIndex) {
      // 如果删的是当前播放的歌曲，重置为 index 或 0
      this.currentSong.playIndex = Math.min(index, this.currentSong.playList.length - 1);
    }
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