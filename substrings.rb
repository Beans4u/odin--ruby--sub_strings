dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
sentence = "Howdy partner, sit down! How's it going?"

def substrings(a_sentence, a_dictionary)
  sentence_words = a_sentence.downcase
  word_count = Hash.new(0)

  a_dictionary.each do |word|
    matches = sentence_words.scan(word)
    matchrate = matches.length
      word_count[word] = matchrate if matchrate > 0
  end
  
  puts "final word_count: #{word_count}"
end

substrings(sentence, dictionary)

# Answer should be: => {
# "down" => 1,
# "go" => 1,
# "going" => 1,
# "how" => 2,
# "howdy" => 1,
# "it" => 2,
# "i" => 3,
# "own" => 1,
# "part" => 1,
# "partner" => 1,
# "sit" => 1
# }
