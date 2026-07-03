sorts

#patient = {roy, peter, rose, alice, david, emily, john, james}.
#symptom = { 
    fever, cough, body_aches, stomach_pain, nausea, vomiting, diarrhea, chest_pain,
    excessive_sweating, trouble_breathing, severe_headache, sensitivity_to_light, sensitivity_to_noise,
    sneezing, runny_nose, sore_throat, itchy_eyes, stiff_neck, headache, extreme_tiredness, feels_very_thirsty, dry_mouth,
    dark_urine, dizziness, frequent_thirst, frequent_urination, shortness_of_breath, wheezing,
    tightness_in_chest, loss_of_taste_or_smell, difficulty_breathing, persistent_headaches,
    pressure_in_chest, trouble_speaking, weakness_one_side_of_the_body, difficulty_seeing, constant_tiredness, pale_skin,
    heartburn, chest_discomfort_after_eating, sour_taste, mood_changes, burning_pain_urination, cloudy_urine,
    mild_fatigue, lower_right_abdomen_pain, facial_pain, blocked_nose, yellow_green_nasal_discharge,
    racing_heart, restlessness, trouble_sleeping, nervousness
}.
#diagnosis = {
    flu, food_poisoning, heart_attack, migraine, common_cold, allergies, meningitis,
    dehydration, diabetes, asthma_attack, anxiety, appendicitis, sinusitis, covid19,
    hypertension, stroke, anemia, gerd, insomnia, uti
}.
#integer = 0..2000.


predicates

has_symptom(#patient, #symptom).
possible_diagnosis(#patient, #diagnosis).
required_symptom(#diagnosis, #symptom, #integer).
user_input(#patient, #symptom).
weighted_match(#patient, #diagnosis, #integer).
better_or_equal_match(#patient, #diagnosis, #diagnosis).
most_likely_diagnosis(#patient, #diagnosis).

rules

% A patient has a symptom if it's in the user input
has_symptom(Patient, Symptom) :- user_input(Patient, Symptom).
-has_symptom(Patient, Symptom) :- not user_input(Patient, Symptom).

% Possible diagnosis based on matching symptoms
possible_diagnosis(Patient, Diagnosis) :-
    has_symptom(Patient, Symptom),
    required_symptom(Diagnosis, Symptom, Weight),
    Weight > 40. % The weight threshold. This can be varied according to the requirement.


% Calculate the weighted match for a diagnosis
weighted_match(Patient, Diagnosis, TotalWeight) :-
    TotalWeight = #sum { Weight, Symptom : 
        has_symptom(Patient, Symptom),
        required_symptom(Diagnosis, Symptom, Weight) }.

% Compare diagnoses based on weighted matches
better_or_equal_match(Patient, Diagnosis1, Diagnosis2) :-
    weighted_match(Patient, Diagnosis1, Weight1),
    weighted_match(Patient, Diagnosis2, Weight2),
    Weight1 >= Weight2.

-better_or_equal_match(Patient, Diagnosis1, Diagnosis2) :-
    weighted_match(Patient, Diagnosis1, Weight1),
    weighted_match(Patient, Diagnosis2, Weight2),
    Weight1 < Weight2.

% Select the most likely diagnosis
most_likely_diagnosis(Patient, Diagnosis) :-
    weighted_match(Patient, Diagnosis, MaxWeight),
    MaxWeight = #max { Weight : weighted_match(Patient, _, Weight) }.

% Required symptoms for diagnoses

required_symptom(flu, fever, 41).
required_symptom(flu, cough, 50).
required_symptom(flu, body_aches, 100).
required_symptom(flu, sore_throat, 33).

required_symptom(food_poisoning, stomach_pain, 100).
required_symptom(food_poisoning, nausea, 50).
required_symptom(food_poisoning, vomiting, 100).

required_symptom(heart_attack, chest_pain, 100).
required_symptom(heart_attack, excessive_sweating, 100).
required_symptom(heart_attack, trouble_breathing, 100).
required_symptom(heart_attack, nausea, 8).

required_symptom(migraine, severe_headache, 100).
required_symptom(migraine, sensitivity_to_light, 100).
required_symptom(migraine, sensitivity_to_noise, 100).
required_symptom(migraine, nausea, 8).

required_symptom(common_cold, sneezing, 47).
required_symptom(common_cold, runny_nose, 54).
required_symptom(common_cold, sore_throat, 67).
required_symptom(common_cold, mild_fatigue, 100).

required_symptom(allergies, sneezing, 53).
required_symptom(allergies, itchy_eyes, 100).
required_symptom(allergies, runny_nose, 46).

required_symptom(meningitis, fever, 12).
required_symptom(meningitis, stiff_neck, 100).
required_symptom(meningitis, headache, 43).
required_symptom(meningitis, extreme_tiredness, 14).

required_symptom(dehydration, feels_very_thirsty, 100).
required_symptom(dehydration, dry_mouth, 100).
required_symptom(dehydration, dark_urine, 100).
required_symptom(dehydration, dizziness, 17).

required_symptom(diabetes, frequent_thirst, 100).
required_symptom(diabetes, frequent_urination, 57).
required_symptom(diabetes, extreme_tiredness, 86).

required_symptom(asthma_attack, shortness_of_breath, 100).
required_symptom(asthma_attack, wheezing, 100).
required_symptom(asthma_attack, tightness_in_chest, 100).

required_symptom(anxiety, racing_heart, 100).
required_symptom(anxiety, restlessness, 100).
required_symptom(anxiety, trouble_sleeping, 42).
required_symptom(anxiety, nervousness, 100).

required_symptom(appendicitis, lower_right_abdomen_pain, 100).
required_symptom(appendicitis, fever, 12).
required_symptom(appendicitis, nausea, 33).

required_symptom(sinusitis, facial_pain, 100).
required_symptom(sinusitis, blocked_nose, 100).
required_symptom(sinusitis, headache, 57).
required_symptom(sinusitis, yellow_green_nasal_discharge, 100).

required_symptom(covid19, fever, 35).
required_symptom(covid19, cough, 50).
required_symptom(covid19, loss_of_taste_or_smell, 100).
required_symptom(covid19, difficulty_breathing, 100).

required_symptom(hypertension, persistent_headaches, 100).
required_symptom(hypertension, dizziness, 50).
required_symptom(hypertension, pressure_in_chest, 100).

required_symptom(stroke, trouble_speaking, 100).
required_symptom(stroke, weakness_one_side_of_the_body, 100).
required_symptom(stroke, difficulty_seeing, 100).

required_symptom(anemia, constant_tiredness, 54).
required_symptom(anemia, pale_skin, 100).
required_symptom(anemia, dizziness, 33).

required_symptom(gerd, heartburn, 100).
required_symptom(gerd, chest_discomfort_after_eating, 100).
required_symptom(gerd, sour_taste, 100).

required_symptom(insomnia, trouble_sleeping, 58).
required_symptom(insomnia, constant_tiredness, 46).
required_symptom(insomnia, mood_changes, 100).

required_symptom(uti, burning_pain_urination, 100).
required_symptom(uti, frequent_urination, 43).
required_symptom(uti, cloudy_urine, 100).

% Sample user inputs

user_input(peter, fever).
user_input(peter, cough).
user_input(peter, body_aches).

user_input(roy, chest_pain).
user_input(roy, excessive_sweating).
user_input(roy, trouble_breathing).

user_input(rose, sneezing).
user_input(rose, itchy_eyes).

user_input(alice, yellow_green_nasal_discharge).
user_input(alice, blocked_nose).
user_input(alice, facial_pain).

user_input(david, fever).
user_input(david, cough).

user_input(emily, nausea).
user_input(emily, dizziness).
user_input(emily, vomiting).

user_input(john, trouble_sleeping).
user_input(john, constant_tiredness).

user_input(james, persistent_headaches).
user_input(james, trouble_speaking).



% Queries
% 1. has_symptom(roy, sneezing).  % Check if Roy has "sneezing".
% 2. has_symptom(roy, Symptom).   % List all symptoms for Roy.
% 3. possible_diagnosis(roy, Diagnosis).  % List all possible diagnoses for Roy.
% 4. weighted_match(roy, heart_attack, Weight).  % Get the weighted match for "heart_attack" for Roy.
% 5. better_or_equal_match(roy, heart_attack, flu).  % Compare two diagnoses for Roy.
% 6. most_likely_diagnosis(roy, Diagnosis).  % Get the most likely diagnosis for Roy.
% 7. required_symptom(flu, Symptom, Weight).  % List symptoms and weights for "flu".
% 8. required_symptom(Diagnosis, sneezing, Weight).  % List diagnoses requiring "sneezing".
