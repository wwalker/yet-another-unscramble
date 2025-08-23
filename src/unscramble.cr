class Unscramble
  @letters = [] of Char
  @matches = [] of String

  def initialize
    @letters = ARGV[0].chars.to_a
    # @letters = [ARGV[0].chars]
  end

  def add_if_match(word : String)
    letters = @letters.dup
    match = true
    word.each_char do |ch|
      if index = letters.index(ch)
        letters.delete_at(index)
      else
        match = false
        break
      end
    end
    match && @matches << word
  end

  def run
    puts "Unscrambling these letters: #{@letters}"
    WORDLIST.each do |word|
      next if word.size < 3
      next if word.size > @letters.size
      add_if_match(word)
    end
    STDERR.puts Time.utc.to_s("%s.%N")
    @matches.sort.each{|m|puts m}
    STDERR.puts Time.utc.to_s("%s.%N")
  end
end

STDERR.puts Time.utc.to_s("%s.%N")
require "./words.cr"
# WORDLIST = File.read("/usr/share/dict/words").lines
# WORDLIST = {{ read_file("#{__DIR__}/../files/words").lines }}
STDERR.puts Time.utc.to_s("%s.%N")
Unscramble.new.run
STDERR.puts Time.utc.to_s("%s.%N")
