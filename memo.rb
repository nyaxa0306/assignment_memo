require "csv"

while true
  puts "[1] 新規メモ作成 / [2] 既存メモ編集"
  memo_type = gets.to_i

  if memo_type == 1
    puts "新規作成：ファイル名を入力(拡張子除く)"
   file_name = gets.chomp

    puts "内容を記入して下さい"
    puts "Ctrl + Dで保存"
    input_memo = readlines(chomp: true)

    CSV.open("#{file_name}.csv", "w") do |csv|
    csv << [input_memo]
    end
  break

  elsif memo_type == 2
    puts "既存編集：ファイル名を入力(拡張子除く)"
    file_name = gets.chomp

    memo_content = CSV.read("#{file_name}.csv")
    puts memo_content

    puts "内容を編集して下さい"
    puts "Ctrl + Dで保存"
    input_memo = readlines(chomp: true)
    CSV.open("#{file_name}.csv", "a") do |csv|
    csv <<[input_memo]
    end
  break

  else
    puts "無効な入力"
  end
end