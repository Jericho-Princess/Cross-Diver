[_tb_system_call storage=system/_chapter310.ks]

[call  storage="system/_chapter_init.ks"  target=""  ]
[cm  ]
*start

[if exp="typeof f.mental !== 'number' && typeof f.mental_max !== 'number'"]

[new_game_init]

[endif]

[if exp="typeof f.mental_max !== 'number'"]

[eval exp="f.mental_max = 100"]

[endif]

[if exp="typeof f.mental !== 'number'"]

[eval exp="f.mental = f.mental_max"]

[endif]

[eval exp="f.gameover_retry_id = 310"]

[eval exp="f.mental_overlay_active = 0"]

[eval exp="f.mental_warning_done = 0"]

[eval exp="f.ch310_progress = 0"]

[eval exp="f.ch310_seen = {}"]

[playse  volume="15"  time="1000"  buf="0"  storage="breathing.mp3"  loop="true"  fadein="true"  ]
[wait  time="2000"  ]
[place_bg storage="dive-door_opend.png"]

[name_clear]

[tb_start_text mode=1 ]
この扉だ。この先がアオハルさんの心の世界になっている。[p]
アオハルさんはこの自分自身の世界で閉じ込められているそうだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（アオハルさんにこの中で自分に会ってくれと頼まれたな。）[p]
（ドアはすでに開いている。自力で開けてくれたようだ。）[p]
（よし、行くぞ。）[p]
[_tb_end_text]

[playse  volume="100"  time="0"  buf="2"  storage="leather-shoe-footsteps.mp3"  ]
[place_title text="＜アオハル＞心の世界"]

[stopse  time="1000"  buf="2"  fadeout="true"  ]
[playbgm  volume="80"  time="1000"  loop="true"  storage="Creak.mp3"  fadein="true"  ]
[place_bg storage="aoharu-theater_outside.png" dive_gauge="true"]

[wait  time="1250"  ]
[name_clear]

[tb_start_text mode=1 ]
アオハルさんの心の世界だ。[p]
ここはまるで歪な劇場のようだ。ライトアップが不気味に輝いている。[p]
劇場から音が聞こえてくる。あそこに誰かいるようだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=4 ]
（とりあえず、入ってみよう。）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="劇場に入る"  target="*Enter"  ]
[s  ]
*Enter

[mental_damage value="3"]

[place_title text="アオハルの心の世界/n１Ｆ 受付エントランス"]

[place_bg storage="aoharu-theater_entrance.png"]

[name_clear]

[tb_start_text mode=1 ]
ここは受付エントランスのようだ。ここには誰もいないようだ。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[wait  time="2000"  ]
[tb_show_message_window  ]
[name_announce]

[tb_start_text mode=1 ]
当劇場へようこそお越しくださいました。素敵な時をお過ごしください。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（アナウンス…これはアオハルさんの声だな。思ったよりも歓迎されているな。）[p]
（メインステージの方から音がしているが…）[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Lobby_menu"  ]
*Lobby

[place_title text="アオハルの心の世界/n１Ｆ　受付エントランス"]

[place_bg storage="aoharu-theater_entrance.png"]

[if exp="f.ch310_progress !== 0"]

[if exp="f.ch310_seen.lobby_announcement !== 1"]

[eval exp="f.ch310_seen.lobby_announcement = 1"]

[name_clear]

[tb_start_text mode=1 ]
受付エントランスだ。[p]
[_tb_end_text]

[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[name_clear]

[name_announce]

[tb_start_text mode=1 ]
本日のスペシャルパフォーマンス公演は終了いたしました。[r]またのご来場お待ちしております。[p]
[_tb_end_text]

[endif]

[endif]

*Lobby_menu

[name_you]

[tb_start_text mode=4 ]
（どこに行こうか？）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="１Ｆ　メインステージ"  target="*Stage"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="Ｂ１Ｆ　バックヤード"  target="*Backyard"  ]
[s  ]
*Backyard

[if exp="f.ch310_progress === 2"]

[jump  storage="chapter310.ks"  target="*Backyard_ready"  ]
[endif]

[if exp="f.ch310_seen.backyard_first === 1"]

[jump  storage="chapter310.ks"  target="*Backyard_return"  ]
[endif]

[eval exp="f.ch310_seen.backyard_first = 1"]

[mental_damage value="3"]

[place_title text="アオハルの心の世界/nＢ１Ｆ　バックヤード"]

[place_bg storage="aoharu-theater_backroom-1.png"]

[name_clear]

[tb_start_text mode=1 ]
バックヤードだ。スタッフ通用口や様々な裏方へはここから行けるようだ。[p]
[_tb_end_text]

[playse  volume="100"  time="500"  buf="3"  storage="leather-shoe-footsteps.mp3"  fadein="false"  loop="true"  ]
[name_you]

[tb_start_text mode=1 ]
（少し暗いな…ここに人はあまり出入りしていないようだな。）[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="2000"  ]
[place_bg storage="aoharu-theater_backroom-2.png"]

[stopse  time="100"  buf="3"  fadeout="true"  ]
[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
（エレベーターか。ここから別のフロアに行けそうだ。）[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Backyard_menu"  ]
*Backyard_menu

[name_you]

[tb_start_text mode=4 ]
（このあたりを少し調べてみるか。）
[_tb_end_text]

[wait  time="1250"  ]
[if exp="f.ch310_seen.backyard_call === 1"]

[glink  color="gray"  storage="chapter310.ks"  size="25"  text="エレベーターを呼ぶ"  target="*Backyard_call"  name="ch310_used"  ]
[else]

[glink  color="black"  storage="chapter310.ks"  size="25"  text="エレベーターを呼ぶ"  target="*Backyard_call"  ]
[endif]

[if exp="f.ch310_seen.backyard_window === 1"]

[glink  color="gray"  storage="chapter310.ks"  size="25"  text="横の窓口を調べる"  target="*Backyard_window"  name="ch310_used"  ]
[else]

[glink  color="black"  storage="chapter310.ks"  size="25"  text="横の窓口を調べる"  target="*Backyard_window"  ]
[endif]

[glink  color="black"  storage="chapter310.ks"  size="25"  text="エントランスに戻る"  target="*Backyard_leave"  ]
[iscript]
TYRANO.kag.layer.getFreeLayer().find(".ch310_used")
.css("pointer-events", "none")
.attr({"aria-disabled": "true", "tabindex": "-1"})
.off("click")
.on("click", function (event) {
event.stopImmediatePropagation();
event.preventDefault();
});
[endscript]

[s  ]
*Backyard_call

[if exp="f.ch310_seen.backyard_call === 1"]

[jump  storage="chapter310.ks"  target="*Backyard_menu"  ]
[endif]

[eval exp="f.ch310_seen.backyard_call = 1"]

[name_clear]

[tb_start_text mode=1 ]
俺はエレベーターのスイッチを押した。[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
反応が無い。今は使われていないようだ。[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Backyard_menu"  ]
*Backyard_window

[if exp="f.ch310_seen.backyard_window === 1"]

[jump  storage="chapter310.ks"  target="*Backyard_menu"  ]
[endif]

[eval exp="f.ch310_seen.backyard_window = 1"]

[name_clear]

[tb_start_text mode=1 ]
窓口があるが、閉まっているようだ。呼びかけても応答はない。[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Backyard_menu"  ]
*Backyard_leave

[if exp="f.ch310_progress === 0"]

[name_you]

[playse  volume="100"  time="200"  buf="3"  storage="leather-shoe-footsteps.mp3"  fadein="true"  ]
[tb_start_text mode=1 ]
（まずはメインステージから探索してみよう。裏方へ行くのは後回しだ。）[p]
[_tb_end_text]

[mental_damage value="2"]

[stopse  time="1000"  buf="3"  fadeout="true"  ]
[endif]

[jump  storage="chapter310.ks"  target="*Lobby"  ]
*Backyard_return

[if exp="f.ch310_seen.backyard_return !== 1"]

[eval exp="f.ch310_seen.backyard_return = 1"]

[mental_damage value="2"]

[place_title text="アオハルの心の世界/nＢ１Ｆ　バックヤード"]

[place_bg storage="aoharu-theater_backroom-1.png"]

[name_clear]

[tb_start_text mode=1 ]
バックヤードだ。スタッフ通用口や様々な裏方へはここから行けるようだ。[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
前回ここに来た時から変化はないようだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（妙な気配がする。この世界にも何かいるようだな…警戒しよう。）[p]
[_tb_end_text]

[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[name_clear]

[name_announce]

[tb_start_text mode=1 ]
業務放送です。各スタッフはお客様へのお出口案内をお願い致します。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（とりあえず戻るしかないか。）[p]
[_tb_end_text]

[endif]

[jump  storage="chapter310.ks"  target="*Lobby"  ]
*Stage

[if exp="f.ch310_progress !== 0"]

[jump  storage="chapter310.ks"  target="*Stage_return"  ]
[endif]

[mental_damage value="2"]

[place_title text="アオハルの心の世界/n１Ｆ　メインステージ"]

[place_bg storage="aoharu-theater_stage-1.png"]

[name_clear]

[tb_start_text mode=1 ]
メインステージだ。舞台の上にはアオハルさんがいる。[r]何やらパフォーマンスをしているようだ。[p]
[_tb_end_text]

[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[name_clear]

[name_announce]

[tb_start_text mode=1 ]
現在スペシャルパフォーマンスを公開中です。是非ごゆっくりお楽しみください。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（ナイフのジャグリングだ。アオハルさんは思ったよりも元気そうに見えるが…？）[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
おっと新しいお客様だ！！お忙しいですか？大丈夫、すぐに凄さが伝わりますよ！？[r]ドラムロールお願い！！ってドラム担当は俺か？[p]
それなら利き手だけでドラムロールしちゃおっかな～？[r]今日は特別！！片手だけでジャグリングやってみせましょう！！[p]
いきますよ～…ハイッ！！[p]
あ、拍手して！！そういう場面だからさ！！[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
彼のパフォーマンスはとても明るく、そしてとても高い技術力だった。[r]そこには一流のパフォーマーの気迫を感じさせるものがあった。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ハイ、以上アオハルでした！！ありがとうございました！！[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
アオハルさんが観客席に手を振り、お辞儀をしている。[r]しかし、観客席には誰もいなかった。[p]
[_tb_end_text]

[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[name_clear]

[name_announce]

[tb_start_text mode=1 ]
以上でスペシャルパフォーマンス公演は終了です。[r]またのご来場をお待ちしております。お出口は…[p]
[_tb_end_text]

[place_bg storage="aoharu-theater_stage-2.png"]

[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu_performer-1.png"  width="641"  height="964"  left="313"  top="69"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
さて…来てくれたんだね。どう？気に入ってくれた！？[p]
お客さんが来ることなんてないから緊張しちゃったよ、アハハ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
アオハルさん…ですよね？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
もちろんそうだよ！！パフォーマンスは任せてよ。受付とかドラムもできるよ？[r]あと、司会もでしょ？それから…えっと…[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それよりも中にいる自分と会ってくれ、とあなた？に頼まれました。[r]今喋ってるあなたのことですか？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_performer-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
あぁ～、なるほどね。ってことは俺じゃないかもね。[p]
だとしたらアイツかな…でも別に会えてもどうにかなるものでもないかもよ？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どういうことですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
それが…ちょっと前から、あいつ喋れなくなっちゃってさ。[r]前は無口でも多少は会話できてたんだけど、今じゃあ…ね？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（喋れなくなった人…か。）[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Stage_talk"  ]
*Stage_talk

[name_you]

[tb_start_text mode=4 ]
（このアオハルさんに聞きたいことは…）
[_tb_end_text]

[wait  time="1250"  ]
[if exp="f.ch310_seen.stage_audience === 1"]

[glink  color="gray"  storage="chapter310.ks"  size="25"  text="観客はいないの？"  target="*Stage_audience"  name="ch310_used"  ]
[else]

[glink  color="black"  storage="chapter310.ks"  size="25"  text="観客はいないの？"  target="*Stage_audience"  ]
[endif]

[if exp="f.ch310_seen.stage_others === 1"]

[glink  color="gray"  storage="chapter310.ks"  size="25"  text="他にもアオハルさんがいる？"  target="*Stage_others"  name="ch310_used"  ]
[else]

[glink  color="black"  storage="chapter310.ks"  size="25"  text="他にもアオハルさんがいる？"  target="*Stage_others"  ]
[endif]

[glink  color="black"  storage="chapter310.ks"  size="25"  text="喋れないその人はどこにいる？"  target="*Stage_direction"  ]
[iscript]
TYRANO.kag.layer.getFreeLayer().find(".ch310_used")
.css("pointer-events", "none")
.attr({"aria-disabled": "true", "tabindex": "-1"})
.off("click")
.on("click", function (event) {
event.stopImmediatePropagation();
event.preventDefault();
});
[endscript]

[s  ]
*Stage_audience

[if exp="f.ch310_seen.stage_audience === 1"]

[jump  storage="chapter310.ks"  target="*Stage_talk"  ]
[endif]

[eval exp="f.ch310_seen.stage_audience = 1"]

[name_you]

[tb_start_text mode=1 ]
パフォーマンス中に観客が見当たりませんでした。あれは練習だったのですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
いや違うよ、あれが本番だよ。[r]今回は君に見てもらえて良かったね、初めてのお客さんだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いつもは？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
誰もいないよ。あれは他の人に見せるためのものじゃないんだ。[r]この世界、それ自体に見せているんだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
何故？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
俺はできる、って証明するためさ。[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Stage_talk"  ]
*Stage_others

[if exp="f.ch310_seen.stage_others === 1"]

[jump  storage="chapter310.ks"  target="*Stage_talk"  ]
[endif]

[eval exp="f.ch310_seen.stage_others = 1"]

[name_you]

[tb_start_text mode=1 ]
喋れなくなった人もいるってことは…あなたとは別のアオハルさんもいるということ？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
お？察しが良いね！！そういうことだよ！！[p]
この劇場をみんなで支えているんだ、役割を分担してね。[r]ここが俺たちの最終防衛ラインだからね。無くなるとマズいんだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
無くなるとどうなるのですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
えっと…[p]
ごめんね、恐ろしいことは考えない主義なんだ。[p]
あ、そうだ！！好きなパフォーマンスとかある？ジャグリング以外でも良いよ？[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Stage_talk"  ]
*Stage_direction

[name_you]

[tb_start_text mode=1 ]
その喋れなくなった人はどこにいますか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あぁ～、地下のモーター室…いや、違うな。[r]前見た時、あそこには誰もいなかったもんな。[p]
最近喋ってないから、わかんないや。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
何か手がかりは？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
えっと…あ、そうだ！！[p]
ちょっと待って。１回聞いてみるね。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_performer-3.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
あ、俺だけど。うん…そうそう、今来てるよ。[p]
それでさ…あの喋れなくなった奴さ、どこにいるか知ってる？[p]
…いや、あそこにはいないだろ？[p]
…うん…オッケー。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
？？？[p]
…話はまとまりましたか？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_performer-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
照明係の奴がいるからさ、そいつに会ってみて。[r]あいつは動き回ってるから、多分知ってるんじゃない？俺はわかんないや。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
自分のことでもわからないのですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
アハハ！！まぁ、そうかも。[p]
俺たちは距離とかそういうのを無視して相互に会話できるし、[r]俺はずっとここにいたしね。[p]
そもそも俺たち同士で直接会う必要もあんまり無いしね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それじゃあ、その照明係さんはどこにいますか？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_performer-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
えっと…あいつは今は照明設備の点検してるから…上の方かな？[r]このステージの袖口から上階に上がれないか…違うか？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あなたはここの構造に詳しくないということですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
お！！察しが良いね！！そういうこと！！[p]
そもそもここを徒歩で移動してるってこと自体がレアなんだよ。[r]ここの探索も俺の仕事じゃないしね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（ずいぶん適当な人だな。）[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
それにこの場所、前に見た時と形が変わってるんだ。[p]
行くなら気を付けてね！！[p]
[_tb_end_text]

[eval exp="f.ch310_progress = 1"]

[jump  storage="chapter310.ks"  target="*Stage_exit_menu"  ]
*Stage_return

[if exp="f.ch310_seen.stage_return !== 1"]

[eval exp="f.ch310_seen.stage_return = 1"]

[mental_damage value="1"]

[endif]

[place_title text="アオハルの心の世界/n１Ｆ　メインステージ"]

[place_bg storage="aoharu-theater_stage-2.png"]

[name_clear]

[tb_start_text mode=1 ]
メインステージだ。さっきのアオハルさんの姿は無い。[p]
[_tb_end_text]

*Stage_exit_menu

[name_you]

[tb_start_text mode=4 ]
（それじゃあ、次は…）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="舞台袖"  target="*Wings"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="受付エントランス"  target="*Stage_to_lobby"  ]
[s  ]
*Stage_to_lobby

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[if exp="f.ch310_seen.stage_to_lobby !== 1"]

[eval exp="f.ch310_seen.stage_to_lobby = 1"]

[mental_damage value="2"]

[endif]

[jump  storage="chapter310.ks"  target="*Lobby"  ]
*Wings

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[if exp="f.ch310_progress === 2"]

[if exp="f.ch310_seen.lighting_return === 1"]

[mental_damage value="2"]

[endif]

[place_title text="アオハルの心の世界/n１Ｆ　舞台袖"]

[place_bg storage="aoharu-theater_wings.png"]

[jump  storage="chapter310.ks"  target="*Wings_menu"  ]
[endif]

[mental_damage value="3"]

[place_title text="アオハルの心の世界/n１Ｆ　舞台袖"]

[place_bg storage="aoharu-theater_wings.png"]

[name_clear]

[tb_start_text mode=1 ]
舞台袖だ。華やかなステージとは違い、ここは少し暗い雰囲気のようだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（鏡が割れているな。事故というよりも誰かが割ったような感じだ。）[p]
[_tb_end_text]

[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[name_clear]

[name_announce]

[tb_start_text mode=1 ]
業務放送です。各スタッフはお客様へのお出口案内をお願い致します。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（たしか…照明係が上の方にいると言っていたな。上って２階のことか？）[p]

[_tb_end_text]

*Wings_menu

[name_you]

[tb_start_text mode=4 ]
（とりあえず階段を上ってみよう。）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="２Ｆ　調光室"  target="*Lighting"  ]
[s  ]
*Lighting

[mental_damage value="2"]

[place_title text="アオハルの心の世界/n２Ｆ　調光室"]

[place_bg storage="aoharu-theater_light.png"]

[if exp="f.ch310_progress === 2"]

[jump  storage="chapter310.ks"  target="*Lighting_repeat"  ]
[endif]

[name_clear]

[tb_start_text mode=1 ]
２階の調光室だ。照明機材が並んでおり、操作盤が稼働している。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（照明係さんは…）[p]
[_tb_end_text]

[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu_light-1.png"  width="528"  height="785"  left="379"  top="98"  reflect="false"  ]
[name_you]

[tb_start_text mode=1 ]
（いた。彼に間違いない。話しかけてみよう。）[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
はぁ～ヤバいな、コレ…さっきも切れかかってたしな…ここが断線してんのかな？[p]
ケーブル端子が折れてんのかな？次の本番もやばいかもなぁ。[p]
うわ…どうしよ…[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あ、あの…アオハルさん？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_light-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
うわ！！何！？どしたの？問題？これ点灯してなかった？コレ点いてなかったよね？[r]やっぱりそうだよなぁ、だからこれで本番するのやめとけって言ったんだよ。[p]
どうするんだよ、返金対応だとまたスタッフが…えっと…？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あ、あの…大丈夫です。クレームとかじゃないです。[r]さっきステージに立ってた人から、[r]あなたに会ってみてくれって言われて来たのですけど。[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu_light-3.png"  width="641"  height="964"  left="341"  top="68"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
え、あ、そういうことか、はいはい。[r]うわ、ごめんなさいね、＜早とちり＞をしちゃって。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それで喋れなくなったっていう人を探しているのですけど。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あぁ、＜最初の人＞だね。いるよ。まだどっかにいるはずだよ。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_light-4.png"  ]
[tb_start_text mode=1 ]
えっとたしか…[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_light-3.png"  ]
[tb_start_text mode=1 ]
楽屋だ…３階の楽屋にいたよ。前にちょろっと入った時にはそこにいたよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
その楽屋で会話したりはしました？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
いや、ダメだったよ。黙り込んでてさ…前からずっとあんな感じかな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そうですか。いつからその状態に？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_light-4.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
たしか…まだ僕たちが売れてなかった時にさ、[r]イベント会場の運営の人とモメたんだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
その時からそういう状態に？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
いや待って、違うな。モメたのもだいぶ前の話だよ。[r]喋らなくなったのはそれよりもずっと後じゃないかな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
他に原因が？それともはっきりした原因が無い可能性も？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_light-3.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
そうかもね。他の僕たちとかはずっとうまくやれてたから、[r]身体の不調とかじゃないと思うけど…[p]
ごめんね、ちゃんと答えられなくてさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（この照明係の人がわかっていないのか…？）[p]
（それとも、本当に大きな出来事があったわけじゃないのか。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
その人と会ってみたいです。その楽屋にはどうやったら行けますか？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_light-4.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
君みたいに徒歩で行く場合だと…エレベーターかな？[r]地下のスタッフ用バックヤードからエレベーターで行けると思う。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
わかりました。行ってみます。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_light-3.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
気をつけてね、あそこは繊細だからさ。[p]
それとエレベーターはエレベーター係の人じゃないと動かせないよ。[r]窓口を開けておくように言っておくから、そいつに話しかけて。[p]
行き方はわかる？ここからなら…まず階段を降りてすぐに曲がって、ステージに戻る。[p]
ステージの観客席の間を通って受付エントランスに戻る。[p]
で、エントランスの端っこにある階段から地下１階に行けるから、[r]その地下１階で突き当たりを進んで、それから…[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
だいたいわかりました。大丈夫です。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ホント？大丈夫？僕は基本的に手が離せないから、ずっとここにいるよ。[p]
だからさ、わからなくなったらさ、ここに戻ってきてよ？また教えるから。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ありがとうございます。[p]
[_tb_end_text]

[eval exp="f.ch310_progress = 2"]

[name_you]

[tb_start_text mode=4 ]
（地下１Ｆにあるエレベーターに向かおう。）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="受付エントランスに戻る"  target="*Lighting_return"  ]
[s  ]
*Lighting_repeat

[name_clear]

[tb_start_text mode=1 ]
調光室だ。どうやら誰もいないようだ。[p]
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="受付エントランスに戻る"  target="*Lighting_return"  ]
[s  ]
*Lighting_return

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[if exp="f.ch310_seen.lighting_return !== 1 && f.ch310_seen.lighting_return !== 2"]

[eval exp="f.ch310_seen.lighting_return = 1"]

[mental_damage value="3"]

[elsif exp="f.ch310_seen.lighting_return === 1"]

[eval exp="f.ch310_seen.lighting_return = 2"]

[mental_damage value="1"]

[endif]

[jump  storage="chapter310.ks"  target="*Lobby"  ]
*Backyard_ready

[mental_damage value="3"]

[place_title text="アオハルの心の世界/nＢ１Ｆ　バックヤード"]

[place_bg storage="aoharu-theater_backroom-1.png"]

[name_clear]

[tb_start_text mode=1 ]
バックヤードだ。ここにエレベーター係の人がいるはずだ。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[playse  volume="100"  time="0"  buf="3"  storage="leather-shoe-footsteps.mp3"  ]
[wait  time="2000"  ]
[place_bg storage="aoharu-theater_backroom-2.png"]

[stopse  time="100"  buf="3"  fadeout="true"  ]
[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
（窓口は閉まってるようだが…？）[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
来たか…今、窓口を開ける。[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="shutter.mp3"  ]
[wait  time="1500"  ]
[place_bg storage="aoharu-theater_backroom-3.png"]

[name_aoharu]

[tb_start_text mode=1 ]
夜遅くに連絡してすまない。[r]どうしてもアンタに急ぎで会いたかったんだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あなたがエレベーター係の人ですね？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そうだ。他にも色々やってるが、今回はその認識でも良い。[p]
エレベーターが必要なんだろ？すぐに起動してやるよ、まだ動くと良いけどな。[p]
ちょっと待ってろ…[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="2000"  ]
[tb_show_message_window  ]
[playse  volume="100"  time="0"  buf="4"  storage="elevator-moving.mp3"  loop="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
動いたようだ。これで上階に行けるはずだ。[p]
それにしても、まさかアンタがここまで来てくれるなんてな。[r]全部が終わった後、どうお礼をすべきか。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いや、迎えてくれる人あっての今回の来訪です。[r]それよりも楽屋にいる人に会いたいのですけど。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
話は聞いてるよ、アイツだな。[p]
いつからかな？アイツ、俺達と会話をしなくなってしまって…[p]
でも、アンタなら今のアイツとも喋ったりできるかもしれないな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
何か喋れなくなったきっかけとかはありますか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
きっかけになるような事…[p]
もしかすると…そんなものは無いのかもしれない。[p]
でも、アイツは結果的にはダウンしてしまった。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ダウン…？彼は元気そうでしたよ。ここ数日も僕とずっと喋ってました。[r]彼はずっと生き続けていたはず、あの街でずっと。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
でも自分では喋っていなかったんだ。ずっと俺たちがこの舞台を回していたんだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…というと？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
アイツ、自分を忘れたいんだろうな。馬鹿なヤツさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
忘れる？自分のことを？[p]
[_tb_end_text]

[wait  time="1250"  ]
[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[name_clear]

[name_announce]

[tb_start_text mode=1 ]
地下１階です。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…来たぞ、エレベーターだ。[p]
中で話そうか、乗ってくれ。[p]
[_tb_end_text]

[mental_damage value="3"]

[place_title text="アオハルの心の世界/nスタッフ用エレベーター"]

[place_bg storage="aoharu-theater_elevator-1.png"]

[name_aoharu]

[tb_start_text mode=1 ]
誰かと喋る時はいつも俺達３人の誰かが対応している。[r]外の世界でもそうさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
人には色々な側面がある、という言葉だけでは表現できないですね。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ずっとそうしてたらアイツ…そのまま寝てしまったんだ。[p]
もうずっと動かないと思ってた…アンタのことを知るまではな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
彼と…会話ができるといいですね。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そうだな。[p]
楽屋以外でも目星をつけてある場所があるなら言ってくれ。[r]そこまで案内しよう。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（ここはかなり入り組んだ構造だ。あまり時間に余裕は無いが…）[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Elevator_menu"  ]
*Elevator_menu

[name_you]

[tb_start_text mode=4 ]
（気になる場所は…）
[_tb_end_text]

[wait  time="1250"  ]
[if exp="f.ch310_seen.motor === 1"]

[glink  color="gray"  storage="chapter310.ks"  size="25"  text="Ｂ２Ｆ　モーター室"  target="*Motor"  name="ch310_used"  ]
[else]

[glink  color="black"  storage="chapter310.ks"  size="25"  text="Ｂ２Ｆ　モーター室"  target="*Motor"  ]
[endif]

[if exp="f.ch310_seen.gallery === 1"]

[glink  color="gray"  storage="chapter310.ks"  size="25"  text="２Ｆ　ギャラリー席"  target="*Gallery"  name="ch310_used"  ]
[else]

[glink  color="black"  storage="chapter310.ks"  size="25"  text="２Ｆ　ギャラリー席"  target="*Gallery"  ]
[endif]

[glink  color="black"  storage="chapter310.ks"  size="25"  text="３Ｆ　楽屋"  target="*Third_floor"  ]
[iscript]
TYRANO.kag.layer.getFreeLayer().find(".ch310_used")
.css("pointer-events", "none")
.attr({"aria-disabled": "true", "tabindex": "-1"})
.off("click")
.on("click", function (event) {
event.stopImmediatePropagation();
event.preventDefault();
});
[endscript]

[s  ]
*Motor

[if exp="f.ch310_seen.motor === 1"]

[jump  storage="chapter310.ks"  target="*Elevator_menu"  ]
[endif]

[eval exp="f.ch310_seen.motor = 1"]

[name_you]

[tb_start_text mode=1 ]
地下のモーター室へ。ステージの人がその場所のことをボソッと言っていた。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あそこには変わった物は何も無いが…[p]
わかった、案内しよう。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[playse  volume="80"  time="0"  buf="2"  storage="elevator-moving.mp3"  ]
[quake  time="6000"  count="8"  hmax="2"  wait="false"  vmax="3"  ]
[wait  time="6000"  ]
[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[tb_show_message_window  ]
[name_clear]

[name_announce]

[tb_start_text mode=1 ]
地下２階です。[p]
[_tb_end_text]

[mental_damage value="2"]

[place_title text="アオハルの心の世界/nＢ２Ｆ　モーター室"]

[place_bg storage="aoharu-theater_mortor.png"]

[playse  volume="40"  time="0"  buf="4"  storage="mortor.mp3"  loop="true"  ]
[name_clear]

[tb_start_text mode=1 ]
地下のモーター室だ。固く施錠されている。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
厳重に施錠されているようですね。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ここが止まるとマズいからな。＜いたずら＞されないように俺が施錠しているんだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
マズいとは？[p]
[_tb_end_text]

[chara_show  name="アオハル"  time="1000"  wait="true"  storage="chara/14/aoharu_elevator-1.png"  width="552"  height="830"  left="359"  top="85"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
このモーターで俺たちを切り替えてるんだ。[r]常に誰かが出てないと、外の世界に対応できなくなる。[p]
このモーターが止まると、ここは意味を失う。[r]そうなると、きっとこの劇場も崩れてしまうだろうな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ここを守っている…この劇場をずっと残したいと思ってますか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
…わからない。[p]
でも、ここがあったから自殺とか、バカなことをせずに生きてこられた。[r]それは事実だ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
死にたいと思う時が過去に？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あぁ、ずっとそうだったさ。長い間な…[p]
さて、モーターはアンタにも触らせないようにしてるんだ。[r]観光案内は終わりだ、エレベーターに乗ってくれ。[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="1000"  wait="true"  pos_mode="true"  ]
[stopse  time="450"  buf="4"  fadeout="true"  ]
[place_bg storage="aoharu-theater_elevator-1.png"]

[name_aoharu]

[tb_start_text mode=1 ]
それで…次はどこに行くんだ？[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Elevator_menu"  ]
*Gallery

[if exp="f.ch310_seen.gallery === 1"]

[jump  storage="chapter310.ks"  target="*Elevator_menu"  ]
[endif]

[eval exp="f.ch310_seen.gallery = 1"]

[name_you]

[tb_start_text mode=1 ]
２Ｆの観客席へ。ステージの人から見えていた景色を調べたいです。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
良いけど、今は通れる場所は少ないぞ？あの辺は危なっかしいからな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
お願いします。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[playse  volume="80"  time="0"  buf="2"  storage="elevator-moving.mp3"  ]
[quake  time="6000"  count="8"  hmax="2"  wait="false"  vmax="3"  ]
[wait  time="6000"  ]
[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[tb_show_message_window  ]
[name_clear]

[name_announce]

[tb_start_text mode=1 ]
２階です。[p]
[_tb_end_text]

[mental_damage value="2"]

[place_title text="アオハルの心の世界/n２Ｆ　ギャラリー席"]

[place_bg storage="aoharu-theater_gallery.png"]

[name_clear]

[tb_start_text mode=1 ]
ギャラリー席だ。席はたくさんあるが、観客は１人もいない。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ここからでもステージがよく見える。思ったよりも広い劇場ですね。[p]
[_tb_end_text]

[chara_show  name="アオハル"  time="1000"  wait="true"  storage="chara/14/aoharu_elevator-1.png"  width="639"  height="962"  left="326"  top="84"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
俺たちには広すぎるさ。最初はもっと小さい場所だったはずだ。[p]
舞台の袖口はもう見たか？最初はあそこで４人集まってたんだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あの小道具や割れた鏡が置いてあった場所ですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そうだ。[p]
鏡…割れてたのか？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あれ…たしか割れてたはずですけど。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
＜誰か＞がいたずらしてるんだろうな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
誰かって？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
俺は見たことがないけどな…そういうのがいるのを。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…？[p]
向こうの廊下は行けますか？エントランスに続く階段通路かな？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あそこは無理だな。俺が施錠してる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
行けないのか…壊れていたりするんですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そういうのではないけどさ…あそこはあんまり良くないんだよ。[r]あっちは上の階と繋がっててさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ここは…こんなもんだな。[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="1000"  wait="true"  pos_mode="true"  ]
[place_bg storage="aoharu-theater_elevator-1.png"]

[name_aoharu]

[tb_start_text mode=1 ]
それで…次はどこに行くんだ？[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Elevator_menu"  ]
*Third_floor

[name_you]

[tb_start_text mode=1 ]
３Ｆへ。楽屋はそこにあるんですよね？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
形が変わってなければ、３Ｆのバックステージから行けるはず。[p]
それと…エレベーターが開いた後は俺が先に行く。[r]アンタが行くのは俺が安全を確かめてからだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…わかりました？[p]
[_tb_end_text]

[tb_hide_message_window  ]
[playse  volume="80"  time="0"  buf="2"  storage="elevator-moving.mp3"  ]
[quake  time="6000"  count="8"  hmax="2"  wait="false"  vmax="3"  ]
[wait  time="6000"  ]
[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[tb_show_message_window  ]
[name_clear]

[name_announce]

[tb_start_text mode=1 ]
３階です。[p]
[_tb_end_text]

[mental_damage value="5"]

[place_title text="アオハルの心の世界/n３Ｆ　バックステージ"]

[place_bg storage="aoharu-theater_backstage-1.png"]

[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu_elevator-1.png"  width="626"  height="939"  left="342"  top="147"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
待ってろ、ちょっと見てくる。[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[name_you]

[tb_start_text mode=1 ]
…？[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="2000"  ]
[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu_elevator-1.png"  width="626"  height="939"  left="342"  top="147"  reflect="false"  ]
[tb_show_message_window  ]
[name_aoharu]

[tb_start_text mode=1 ]
大丈夫そうだ。よし来てくれ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
何か危険なことがあるのですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
それが…ステージに立ってたパフォーマーの奴がいただろ？[p]
アイツがさ、３Ｆで＜化け物＞を見たって騒いでたことがあったんだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
化け物？ここにあなた以外の何かがいる？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
どうもそうらしい。俺は見たことないんだけど、アイツ、ガチでビビってたからさ。[p]
で、俺もやばいと思って、上の階への道を全部施錠したし、[r]それでエレベーターも止めたんだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それで…その化け物が下の階に降りてきたは？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
一度もない。もう通路は無いから降りて来られないはずだ。[r]このフロアに閉じ込めてるんだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それじゃあ、楽屋の人は？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そこが問題なんだ。アイツを引っ張り出すのが遅れたんだ。[r]結局、ここに置き去りになってる。それから誰も近寄れないわけだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
なるほど。それじゃあちょっと…その化け物に会ってみますね。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
頼むよ。見つけたらボコボコにしてやってくれ。[r]そいつが悪さしてるんだろ？やっつけたら、楽屋のアイツも治るんだよな？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
保証は無いが、うまくいくケースが多かったですね。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
良いね。[p]
俺はエレベーターで待っとくよ、アンタの帰りにこれが無いとヤバいからな。[p]
[_tb_end_text]

[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[name_clear]

[name_announce]

[tb_start_text mode=1 ]
業務放送です。[r]資材搬入につき、エレベータースタッフは１Ｆエントランスまで来てください。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_elevator-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
なんだよ…忙しい時に、クソが。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_elevator-1.png"  ]
[tb_start_text mode=1 ]
アンタ、先に行っててくれ、すぐに戻るからさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
わかりました。こっちは１人でも大丈夫そうです。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
じゃあ頼んだよ。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_elevator-2.png"  ]
[tb_start_text mode=1 ]
クソッ…資材搬入なんか予定してたっけか？[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[wait  time="800"  ]
[name_you]

[tb_start_text mode=4 ]
（さて…行くか。）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="バックステージへ進む"  target="*Hall"  ]
[s  ]
*Hall

[mental_damage value="2"]

[playse  volume="100"  time="0"  buf="3"  storage="leather-shoe-footsteps.mp3"  ]
[place_bg storage="aoharu-theater_backstage-2.png"]

[tb_hide_message_window  ]
[playse  volume="20"  time="0"  buf="4"  storage="whip.mp3"  ]
[wait  time="3000"  ]
[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
（今のは何の音だ？）[p]
（近いな…嫌な気配がする。）[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
廊下の突き当り。左右に道があるが、どちらも鉄格子になっている。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（左は施錠されている。）[p]
[_tb_end_text]

[place_bg storage="aoharu-theater_backstage-4.png"]

[tb_start_text mode=1 ]
（右は…鍵があるが、壊されているのか。ここに進もう。）[p]
[_tb_end_text]

[wait  time="1000"  ]
[place_bg storage="aoharu-theater_backstage-5.png"]

[name_you]

[tb_start_text mode=1 ]
楽屋は…[p]
[_tb_end_text]

[place_bg storage="aoharu-theater_backstage-6.png"]

[name_you]

[tb_start_text mode=1 ]
あった、ここだな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（アオハルさんがこの中にいるはずだ。）[p]
（中がどうなっているか見当もつかない。警戒しておこう。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
よし…行くぞ。[p]
[_tb_end_text]

[mental_damage value="4"]

[playse  volume="70"  time="0"  buf="2"  storage="front-door-open.mp3"  ]
[place_title text="アオハルの心の世界/n３Ｆ　楽屋"]

[stopbgm  time="1000"  fadeout="true"  ]
[place_bg storage="aoharu-theater_makeroom-1.png"]

[name_clear]

[tb_start_text mode=1 ]
楽屋だ。陰鬱な雰囲気だがまだ形は保っているようだ。[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
アオハルさんが楽屋の奥で寝ている。まだ生きているのか？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あ、あの…アオハルさん？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Room_menu"  ]
*Room_menu

[name_you]

[tb_start_text mode=4 ]
…。
[_tb_end_text]

[wait  time="1250"  ]
[if exp="f.ch310_seen.room_concern === 1"]

[glink  color="gray"  storage="chapter310.ks"  size="25"  text="みんなが心配してましたよ？"  target="*Room_concern"  name="ch310_used"  ]
[else]

[glink  color="black"  storage="chapter310.ks"  size="25"  text="みんなが心配してましたよ？"  target="*Room_concern"  ]
[endif]

[glink  color="black"  storage="chapter310.ks"  size="25"  text="Sabrina109に会いたかったのでは？"  target="*Room_sabrina"  ]
[if exp="f.ch310_seen.room_god === 1"]

[glink  color="gray"  storage="chapter310.ks"  size="25"  text="神様はあなたのことを忘れない"  target="*Room_god"  name="ch310_used"  ]
[else]

[glink  color="black"  storage="chapter310.ks"  size="25"  text="神様はあなたのことを忘れない"  target="*Room_god"  ]
[endif]

[iscript]
TYRANO.kag.layer.getFreeLayer().find(".ch310_used")
.css("pointer-events", "none")
.attr({"aria-disabled": "true", "tabindex": "-1"})
.off("click")
.on("click", function (event) {
event.stopImmediatePropagation();
event.preventDefault();
});
[endscript]

[s  ]
*Room_concern

[if exp="f.ch310_seen.room_concern === 1"]

[jump  storage="chapter310.ks"  target="*Room_menu"  ]
[endif]

[eval exp="f.ch310_seen.room_concern = 1"]

[name_you]

[tb_start_text mode=1 ]
さぁ、ここから出ましょう。みんなが心配してましたよ？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Room_menu"  ]
*Room_god

[if exp="f.ch310_seen.room_god === 1"]

[jump  storage="chapter310.ks"  target="*Room_menu"  ]
[endif]

[eval exp="f.ch310_seen.room_god = 1"]

[name_you]

[tb_start_text mode=1 ]
誰かがあなたのことを傷つけたり、[r]忘れたりしてしまうことがあるかもしれない。[p]
でも本当の神様はあなたのことを忘れたりしませんよ。[p]
[_tb_end_text]

[tb_eval  exp="f.faith+=1"  name="faith"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.empathy-=1"  name="empathy"  cmd="-="  op="t"  val="1"  val_2="undefined"  ]
[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Room_menu"  ]
*Room_sabrina

[name_you]

[tb_start_text mode=1 ]
アオハルさん、僕は他のあなた３人にもこの劇場で会いました。[r]でも、全員違うってわかりました。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
Sabrina109に会いたかったのは、他の誰でもない。[r]あなた自身だったはずです。違いますか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="3000"  ]
[tb_show_message_window  ]
[tb_start_text mode=1 ]
…彼女は来なかった。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
理由はわからないけど、たしかにその人は来なかった。[p]
でも、あなたはめげずに僕を信じて迎えてくれた。[r]だから僕はここに来れた。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
…でも彼女は来なかった。僕を助けてもらえなかった。[p]
そして僕がもっと…ちゃんとしてればこうならなかった。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それは違う。あなたのせいじゃない。だってあなたは…[p]
[_tb_end_text]

[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[name_clear]

[name_announce]

[tb_start_text mode=1 ]
業務放送です。ご来場中の迷子のお客様のご案内です。[r]３Ｆ楽屋にてお客様がお待ちしております。担当者は至急、対応してください。[p]
[_tb_end_text]

[playse  volume="15"  time="0"  buf="4"  storage="whip.mp3"  loop="true"  ]
[name_you]

[tb_start_text mode=1 ]
何だこの音は？さっきも聞こえたぞ。[p]
[_tb_end_text]

[place_bg storage="aoharu-theater_makeroom-2.png"]

[chara_show  name="アオハル"  time="1000"  wait="true"  storage="chara/14/aoharu_backstage-1.png"  width="626"  height="944"  left="314"  top="76"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
ヤバい…あいつが来たんだ。[p]
さぁ、エレベーターの人と合流して。１Ｆまで降りて早く逃げて。[r]劇場入口のドアも開けてあげるから。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いや、その必要はないです。[r]ここに今向かってきてるヤツ、そいつにも用がありますから。[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="1000"  wait="true"  pos_mode="true"  ]
[place_bg storage="aoharu-theater_makeroom-3.png"]

[name_aoharu]

[tb_start_text mode=1 ]
君は…[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（そいつは目の前の廊下にいる。話で聞いていた[font color=#FFF100]＜化け物＞[resetfont]と呼ばれてたヤツだな。）[p]
（距離が近い、吐き気がしてくる。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=4 ]
（今必要なのは…）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="神の言葉"  target="*Prep_word"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="イエスの血潮"  target="*Prep_blood"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="悪霊への興味"  target="*Prep_interest"  ]
[glink  color="black"  storage="chapter310.ks"  size="25"  text="チョコレート"  target="*Prep_chocolate"  ]
[s  ]
*Prep_word

[tb_eval  exp="f.knowledge+=1"  name="knowledge"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.occult-=3"  name="occult"  cmd="-="  op="t"  val="3"  val_2="undefined"  ]
[name_you]

[tb_start_text mode=1 ]
神の言葉だ。接触前に祈っておこう。[p]
主よ、今から大事な戦いになります。[r]あなたの言葉が、命を与え、守るものとなります。[p]
どうかあなたの言葉が私に力を与えてくださいますように。[r]必要な知恵が与えられますように。[r]イエス様の御名のもとに祈ります。アーメン。[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Leave"  ]
*Prep_blood

[tb_eval  exp="f.faith+=1"  name="faith"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.occult-=5"  name="occult"  cmd="-="  op="t"  val="5"  val_2="undefined"  ]
[name_you]

[tb_start_text mode=1 ]
イエス様の血潮だ。接触前に祈っておこう。[p]
主よ、今から大事な戦いになります。[r]どうか、この者をあなたの血潮によって清め、守ってくださいますように。[p]
イエス様の御名のもとに祈ります。アーメン。[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Leave"  ]
*Prep_interest

[tb_eval  exp="f.occult+=10"  name="occult"  cmd="+="  op="t"  val="10"  val_2="undefined"  ]
[name_you]

[tb_start_text mode=1 ]
（悪霊への興味だ。）[p]
（この劇場を荒らしているのは、どんな奴なのか確かめてやろう。）[p]
（人格を攻撃するタイプなのだろうか？それともまた別のタイプか？）[p]
（まぁいい。行けばわかることだ。）[p]
[_tb_end_text]

[jump  storage="chapter310.ks"  target="*Leave"  ]
*Prep_chocolate

[name_you]

[tb_start_text mode=1 ]
（かなり精神を消耗してしまったようだ。こういう時は…コレだ。）[p]
[_tb_end_text]

[eval exp="f.mental = Math.min(f.mental_max, f.mental + 8)"]

[update_dive_gauge]

[update_mental_warning]

[tb_start_text mode=1 ]
（この味と香り…よし、集中力がみなぎってきた。）[p]
[_tb_end_text]

*Leave

[stopse  time="1000"  buf="4"  fadeout="true"  ]
[name_you]

[tb_start_text mode=1 ]
よし、行くぞ！！[p]
[_tb_end_text]

[tb_hide_message_window  ]
[bg  storage="aoharu-theater_makeroom-3.png"  time="500"  method="crossfade"  wait="true"  ]
[mental_damage value="5"]

[playse  volume="80"  time="0"  buf="2"  storage="front-door-open.mp3"  ]
[bg  storage="black-screen.png"  time="1000"  method="crossfade"  wait="true"  ]
[jump  storage="chapter311.ks"  target=""  ]
