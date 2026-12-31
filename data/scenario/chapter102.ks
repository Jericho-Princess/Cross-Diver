[_tb_system_call storage=system/_chapter102.ks]

[call  storage="system/_chapter_init.ks"  target=""  ]
[tb_hide_message_window  ]
[name_clear]

[chara_hide_all  time="500"  ]
[skipstop]

[autostop]

[bg  storage="chapter-title.png"  time="1250"  method="crossfade"  wait="true"  ]
[playse  volume="70"  time="2000"  buf="0"  storage="chapter-title.mp3"  fadein="true"  ]
[layopt layer="0" page="fore" visible="true"]

[ptext layer="0" page="fore" name="chapter_title_number" x="0" y="218" width="1280px" align="center" size="60" face="'Times New Roman',serif" color="0xffffff" text="Chapter 1" time="1050"]

[ptext layer="0" page="fore" name="chapter_title_name" x="0" y="320" width="1280px" align="center" size="110" face="Georgia,'Times New Roman',serif" color="0xffffff" text="Calling Me" time="1400"]

[l  ]
[free layer="0" page="fore" name="chapter_title_number" time="1500" wait="false"]

[free layer="0" page="fore" name="chapter_title_name" time="1500" wait="false"]

[bg  storage="black-screen.png"  time="1500"  method="crossfade"  wait="true"  ]
[place_title text="聖見＜ヒジリミ＞"]

[playse  volume="100"  time="1000"  buf="0"  storage="street-traffic.mp3"  loop="true"  fadein="true"  ]
[place_bg storage="drive_night.png"]

[name_you]

[tb_start_text mode=1 ]
（あれからどれだけ走っただろう…。今日だけでも４時間？）[r]（いや、もう６時間近く運転している。）[p]
（もうすぐあの街、聖見（ヒジリミ）に到着する。）[r]（現地では俺の住居が用意されているらしいが…。）[p]
（１人で向かう孤独の旅だが、夜の街明かりは自分を優しく照らしてくれている。）[p]
（今日からこの街が＜帰るべき場所＞か…。）[p]
（ここにはショッピングモールがあり、住宅街もある。少し行けば海も見える。）[p]
（都会過ぎず、のんびり暮らすには良い場所かもしれない。）[p]
（良い街じゃないか…。）[p]
（さて、目的地が見えてきた。あそこで[font color=#FFF100] ＜迎えの男＞ [resetfont]と合流すればいい。）[p]
（どんなやつだろうか。話のわかる奴だと良いが…。）[p]
[_tb_end_text]

[tb_hide_message_window  ]
[stopse  time="1000"  buf="0"  fadeout="true"  ]
[jump  storage="chapter103.ks"  target=""  ]
