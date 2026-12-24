# 卒論 本論　with LaTeX
Notionページのこれと中身は一緒 クローン&テンプレートからのリポジトリ複製用です  
https://www.notion.so/cpslab/d593abfdef1341cd81fd96c41c5e2e90?source=copy_link#c1dba1eb7e234b39b5f5fccc871e3a95

## TL;DR
このリポジトリだけで卒論の本論はOK
1. このリポジトリをクローン
2. Overleafにコピー
3. 書き始める

----

CPSLabでは、卒論の本論をLaTeX(ラテフ,テフ)で執筆することになっています。しかしLaTeXは論文らしい組版ができる反面で、以下の特徴を持ちます
1. 専用のコマンドを使って書く必要がある
2. コマンドと文章を書いたあと、論文にするのにコンパイルが必要になる

特徴`1`に対して、 **このリポジトリでは卒論のテンプレートを提供してサポートします。** このリポジトリをテンプレートとすることで、専用のコマンドの使い方を真似しながら学ぶことができますし、空欄を埋めていくだけで卒論の体裁になります。

一方、`2`については、2つの選択肢があります。

## 1. Overleafを使う (おすすめ) 🌿
[Overleaf](https://ja.overleaf.com/)はクラウドのTeX環境で、いちばん楽に卒論を書けます。また、複数のマシンを使っている場合も、これが第一の選択肢になるでしょう。
Overleafを使う場合はさらに、GitHubと併用するオプションがあります
### 1-1. Overleafのみ
- 簡単
- gitでのバージョン管理は基本できない(Overleaf側でヒストリ機能はある)
- Overleafのサーバが落ちると、その間は執筆できなくなる
``` text
1. Overleafのアカウント作成、プロジェクト作成 
2. このリポジトリをクローン
3. 中身をOverleafにコピー
4. 執筆開始
```
### 1-2. Overleaf + GitHub
- バージョン管理ができる
- 手順が若干煩雑
- Overleafのサーバが落ちた場合は、ローカルで続行することが可能

以下のやり方を参考にしてください。  
[https://mti-lab.github.io/blog/2024/12/13/overleaf_git.html](https://mti-lab.github.io/blog/2024/12/13/overleaf_git.html)

## 2. ローカルマシンにLaTeXをインストールしてコンパイルする 💻
使っているPCにLaTeX環境をインストールして執筆します
- Overleafが鯖落ちしても関係ない
- git管理できる、ローカルなのでなんでもできる
- インストール手順そのものは難しくないが、マシンの環境によっては予想外の問題にぶち当たる可能性がある。

``` text
1. TeX Liveをインストール (https://texwiki.texjp.org/?TeX%E5%85%A5%E6%89%8B%E6%B3%95)
2. このリポジトリをテンプレートにして、自分のリポジトリを作成
3. 作成したリポジトリをクローン
4. ターミナルで cd する
5. ターミナルで latexmk main_thesis.tex
6. 執筆のたびに、手順5を実行する
```
<img width="474" height="402" alt="スクリーンショット 2025-12-02 23 57 33" src="https://github.com/user-attachments/assets/51d2ea37-f3dd-44d0-8293-f4199f3a0d47" />

[手順2の補足](https://dev.classmethod.jp/articles/github-template-repository/#:~:text=%E3%81%BE%E3%81%99%E3%80%82-,Template%E3%81%8B%E3%82%89%E6%96%B0%E8%A6%8FRepository%E3%82%92%E4%BD%9C%E6%88%90%E3%81%99%E3%82%8B)

もしローカルの問題が起きた場合は、ビルドスクリプトである`.latexmkrc`ファイルが手がかりになるでしょう。  
いちいち手順5を実行するのが面倒であれば、保存時に自動コンパイルも可能です。調べてみてね

### TeX Liveをインストールせず、Dockerでビルドする 🐳
Dockerがあれば、TeX Liveのインストール(手順1)は不要です。Dockerを起動した状態で、手順5の代わりに以下を実行します
``` sh
# Windows (PowerShell)
.\build.cmd
# Mac / Linux / WSL
./build.sh
```
- PDFは`build/main_thesis.pdf`にできます。中間ファイルも`build/`に入ります
- 初回だけTeX Liveのイメージ(約2.9GB)をダウンロードするので時間がかかります。2回目以降は使い回します
- 日本語のフォントやパッケージは最初から入っています
- Windowsでは、先に[Docker Desktop](https://www.docker.com/products/docker-desktop/)をインストールしてください

梗概や学会の原稿も同じイメージでビルドできます。原稿のフォルダに`build.cmd`(Mac / Linux / WSLでは`build.sh`)と`.latexmkrc`をコピーして、ファイル名を指定してください
``` sh
# Windows (PowerShell)
.\build.cmd paper.tex
# Mac / Linux / WSL
./build.sh paper.tex
```
- `.latexmkrc`はpLaTeX用です。upLaTeXやLuaLaTeXを使う原稿では、学会の指定に合わせて書き換えてください
- 学会が配布している`.cls`や`.sty`は、原稿と同じフォルダに置けば使えます

## FAQ 🤔
### 何かおかしい点がある
Slackで先輩に連絡しましょう。もしこのリポジトリの管理者がいるのなら、きっとPR歓迎でしょう。
### Overleafかローカルかの2つしか選択肢がないのか？
いいえ。例えば[Cloud LaTeX](https://cloudlatex.io/ja)を使うという選択肢があります。ただし何かあったときは、研究室のメンバーからのサポートは限定的になるでしょう。これを書いている人は卒論をCloud LaTeXで書きましたが、保険でGitを併用しました
### LaTeXとTeXは別物か？
別物ですが、差を気にする必要はありません。誤解を恐れず言えばLaTeXはTeXの上位互換なので、現代では基本的にLaTeXを使うことになります。
### Ref.bibというファイルは何か？
参考文献を書くファイルです。このファイルに参考文献を一覧にし、論文内で引用したのち、コンパイルすると、PDFに参考文献リストおよび対応する引照(参照)が出力されます。　　

bibファイルには指定のフォーマットがありますが、
- 引用するのが論文なら、論文が置かれているwebページのどこかから、コピペでとって来れるはずです
- 引用するのがホームページなら、自分でbibのエントリを作成する必要があります

