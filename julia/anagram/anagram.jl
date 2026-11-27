function detect_anagrams(subject, candidates)
    normalized = sort ∘ collect ∘ lowercase
    normalized_subject = normalized(subject)
    isanagram(candidate) = normalized(candidate) == normalized_subject && lowercase(candidate) != lowercase(subject)

    filter(isanagram, candidates)
end
