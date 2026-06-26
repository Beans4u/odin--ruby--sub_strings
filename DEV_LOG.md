# DEV LOG

## Assignment Instruction

"Implement a method #substrings that takes a word as the first argument and then an array of valid substrings (your dictionary) as the second argument. It should return a hash listing each substring (case insensitive) that was found in the original string and how many times it was found."

## Logic: I tried to hack it

I have no idea. I thought it would be easy, but I tried hacking it, and no matter how I web search this, I can't find a solution to my problem, I am officially feeling stuck. So I created a dev log for this one after all.

**I Need to take in:**

```ruby
dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

def substrings(words_to_count, dictionary_words)
# ...
end

p substrings("Howdy partner, sit down! How's it going?", dictionary)
```

I was thinking I can convert the text to an array using `compare_words` `=` `words_to_count.downcase.split` , which worked fine, it produced `["howdy", "partner,", "sit", "down!", "how's", "it", "going?"]`.

From there I attempted to find a way to iterate through the `compare_words` and check if each string had a matching one in `dictionary`. I experimented with `#map`, `#select`, `#count`, `#each`, `#reduce`, fueled by web searches and reading forums and articles, but to no avail. I clearly need to get my 10,000 hours in because this feels so unintuitive to me for some reason.

# Logic: Break it down

I have two arrays of strings. I just need to compare them and find a match. Or, should I convert the array to a string? Are string methods more efficient?

**Concerns:**

- Compare two strings that might have commas an apostrophes. Update: Found [this](https://stackoverflow.com/questions/31387978/how-do-i-remove-punctuation-from-a-array-in-ruby) which strips string of all but the alphabet. Works in test!
- How to look through both arrays at the same time. Update: Found [this](https://reinteractive.com/articles/tutorial-series-for-experienced-rails-developers/array-operations-using-ruby) which checks where the arrays intersect. However, on a test, it eliminated the duplicate words. I found [this](https://stackoverflow.com/questions/38020334/ruby-array-intersection-with-duplicates) on StackOverflow.
- Tally matches (using reduce??)

Update:  
I was thinking I can convert the text to an array using compare_words = words_to_count.downcase.split, which worked fine, it produced ["howdy", "partner,", "sit", "down!", "how's", "it", "going?"].

From there I attempted to find a way to iterate through the compare_words and check if each string had a matching one in dictionary. I experimented with `#map`, `#select`, `#count`, `#each`, `#reduce`, fueled by web searches and reading forums and articles, but to no avail. I clearly need to get my 10,000 hours in because this feels so unintuitive to me for some reason.

LOGIC  
I have two arrays of strings. I just need to compare them and find a match. Or, should I convert the array to a string? Are string methods more efficient?

Concerns:

- Compare two strings that might have commas and apostrophes. Update: Found this which strips a string of all but the alphabet. Works in test!
- How to look through both arrays at the same time. Update: Found this which checks where the arrays intersect. However, on a test, it eliminated the duplicate words. I found this on StackOverflow.
- Tally matches (using reduce??)

```ruby
a_dictionary.each do |word|
  if sentence_words.include?(word)
      word_count[word] += 1
  end
end
```

NOPE this doesn't work

I attempted to process the string using `#scan` while retaining conditional if blocks.

```ruby
if sentence_words.scan("#{word}") { |wordmatch| word.include?(wordmatch)}
    word_count[word] += 1
end
```

**Scan with Regex**  
UPDATE - using [scan](https://docs.ruby-lang.org/en/3.4/String.html#method-i-scan) and [REGEX](https://stackoverflow.com/questions/13311291/using-ruby-to-scan-through-a-string)

Abandoned if/else flow control. Instead of checking if a word exists, I switched to using String#scan without a block to capture all instances of a substring, and measured the size of the resulting collection.

This was a big aha moment, but it took me a very long time to get there and this assignment made me realize that I really need to put my 10,000 hours in. I spent and inordinate amount of time reviewing blog posts, StackOverflow discussions, the profoundly unhelpful Ruby docs with barely any examples that show the true power of their methods... just total frustration.

I really hoped this would come more naturally to me by now, but I am still at a point where if I stop taking notes, I'm all over the place with research. I was taking lots of notes with JavaScript, but decided to stop when I was studying Ruby because TOP suggested to stop taking notes since the documentation is all over the internet. Well, apparently not everything is common sense. I should probably consider upating or expanding the real Ruby docs one day so that they're as comprehensive as some of the JS docs I've come across. Documentation was my whole thing before I started TOP again and I can't help but think about creating or maintaining them.

ANYWAY,  
Final code:

```ruby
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
```

# Lessons learned:

- **Ruby truthiness:** I know this, and yet I forget constantly: In JavaScript I got comfortable using truthiness a certain way for flow control. In Ruby, only false and nil evaluate to falsy. I constantly forget this and run into silent errors. I think this assignment finally drove that one home.
- **Method specifications:** Inspect the type of a method in the irb before writing it into control logic, guessing gets me into trouble.
- **Ruby language perks:** One of my aha moments was remembering that Ruby is fun to write, I simply added "if matchrate > 0" at the end like it was inside me all along. Using that line rather than a control block was a pleasure to write and it was so much easier.
- **Thinking in Ruby:** The biggest takeaway here is to stop thinking in JavaScript, and to take better notes because the Ruby docs leave me wanting.

**Me venting:**  
I'm so glad to be done with this one. It kicked my butt. I learned a lot. I was hoping that the harder work meant a bigger dopamine payoff, but I mostly feel exhausted, like when you start a workout but push too hard, and you don't feel rewarded after, but feel kind of sick instead. But I _am_ a beginner after all, and I should go easy on myself. My love of documenting (in my case, taking notes using recall and additional research as a way of integrating what I learn while reading) was a bigger boon than I anticipated regardless of TOP study advice, and perhaps I should not hold myself back, and instead count this habit as a strength even if it slows me down some. Don't let people tell you not to take notes, especially since things are not explained thoroughly in the docs. Just do it. Find your own way. That is all. ANYWAY. Agh. OMG. Bittersweet mercy. It's finished. It's done.
