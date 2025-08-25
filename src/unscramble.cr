def lts(msg = nil)
  STDERR.puts Time.utc.to_s("%s.%N")
  STDERR.puts "\t#{msg}" if msg
end

class Unscramble
  @letters = [] of Char
  @matches = [] of String

  def initialize
    lts "init array"
    @wl = Array(String).new(400000)
    lts "load file"
    File.read("#{__DIR__}/../files/words").each_line do |l|
      @wl << l.chomp
    end
    lts "loaded"

    @letters = ARGV[0].chars.to_a
    lts "grabbed letters"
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
    lts "Unscrambling these letters: #{@letters}"
    @wl.each do |word|
      next if word.size < 3
      next if word.size > @letters.size
      add_if_match(word)
    end
    lts "unscrambled"
    @matches.sort.each { |m| puts m }
    lts "printed"
  end
end

lts "pre-new()"
unscramble = Unscramble.new
lts "pre-run()"
unscramble.run
lts "game-over"
