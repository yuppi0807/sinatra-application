# frozen_string_literal: true

require 'json'
require 'rack/utils'
require 'securerandom'
require 'sinatra'

enable :method_override

MEMOS_FILE = File.join(__dir__, 'data', 'memos.json')

helpers do
  def h(value)
    Rack::Utils.escape_html(value)
  end
end

def load_memos
  JSON.parse(File.read(MEMOS_FILE))
end

def save_memos(memos)
  File.write(MEMOS_FILE, JSON.generate(memos))
end

def find_memo(id)
  load_memos.find { |memo| memo['id'] == id }
end

def find_memo_from(memos, id)
  memos.find { |memo| memo['id'] == id }
end

def memo_params
  {
    'title' => params['title'].to_s,
    'detail' => params['detail'].to_s
  }
end

get '/' do
  redirect '/memos'
end

get '/memos' do
  @memos = load_memos
  erb :index
end

get '/memos/new' do
  erb :new
end

get '/memos/:id/edit' do
  @memo = find_memo(params['id'])
  halt 404, 'メモが見つかりません' if @memo.nil?

  erb :edit
end

get '/memos/:id' do
  @memo = find_memo(params['id'])
  halt 404, '映画が見つかりません' if @memo.nil?

  erb :show
end

post '/memos' do
  memos = load_memos
  memo = { 'id' => SecureRandom.uuid }.merge(memo_params)
  memos << memo
  save_memos(memos)

  redirect "/memos/#{memo['id']}"
end

patch '/memos/:id' do
  memos = load_memos
  memo = find_memo_from(memos, params['id'])
  halt 404, 'メモが見つかりません' if memo.nil?

  memo.merge!(memo_params)
  save_memos(memos)

  redirect "/memos/#{memo['id']}"
end

delete '/memos/:id' do
  memos = load_memos
  memo = find_memo_from(memos, params['id'])
  halt 404, 'メモが見つかりません' if memo.nil?

  memos.delete(memo)
  save_memos(memos)

  redirect '/memos'
end

not_found do
  status 404
  '404 Not Foundエラーです。'
end
