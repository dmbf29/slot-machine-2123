class SlotMachine
  SYMBOLS = ['🍒', '7️⃣', '🛎️', '⭐️', '🤩']

  def score(reels)
    #Put the symbols into an array
    #Check to see if the number of unique items is 1
    if reels.uniq.size == 1
      index = SYMBOLS.index(reels.first)
      (index + 1) * 10
    elsif reels.uniq.size == 2 && reels.include?("🤩")
      index = SYMBOLS.index(reels.sort[1])
      (index + 1) * 5
    else
      return 0
    end
    #get the index of the repeated symbol + 1 X 10
    #Check to see if the number of unique items is 2 and there is a joker
    #get the index of the middle sorted symbol + 1 X 5
    #if it is not 3 of the same or 2 of the same, return 0
    #Return the score as an integer
  end

  def play
    60.times do
      shuffle_reels
      print @reels.join("\t") + "\r"
      $stdout.flush
      sleep(0.03)
    end
    sleep(0.5)
    return @reels
  end

private

def shuffle_reels
  @reels = []
  3.times { @reels << SYMBOLS.sample }
end

end
