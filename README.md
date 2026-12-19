# Sinatra Application

## 概要
RubyのWebフレームワーク「Sinatra」を使用したWebアプリケーションです。

## 使用技術
- Ruby v4.0.6
- Puma v8.0.0
- Rackup v2.3.0
- Sinatra v4.2.0
- Bundler v4.0.16

## セットアップ

リポジトリをクローンします。

```bash
git clone https://github.com/yuppi0807/sinatra-application.git
cd sinatra-application
```

以下の内容を `Gemfile` に記述します。

```ruby
source "https://rubygems.org"

ruby "4.0.6"

gem "puma", "~> 8.0.0"
gem "rackup", "~> 2.3.0"
gem "sinatra", "~> 4.2.0"
gem 'erb_lint', require: false

# For plain Ruby scripts
group :development do
  gem 'rubocop-fjord', require: false
end
```

Gemをインストールします。

```bash
bundle install
```

以下をターミナルで実施し、アプリを起動します。

```bash
bundle exec ruby app.rb
```

ブラウザで以下にアクセスします。

http://localhost:4567/memos
