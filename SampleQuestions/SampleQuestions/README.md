# Sample Questions (barebone)

Har folder ek Xcode project hai: `<Name>.xcodeproj` kholo → iPhone simulator → Run.
Sirf class wale topics: segue, data passing, table view, segmented control, text field,
slider, switch, alert. Koi WebKit / Stepper / image / code validation nahi.

## Q1 FeedbackSurvey (2 screens)
- ViewController: nameTextField, phoneTextField (Keyboard Type = Number Pad, storyboard me)
  → Start Survey → performSegue("toSurvey") → prepare me name2, phone2
- SurveyVC: 5 labels + 5 segmented controls (Poor / Fair / Good / Excellent, default Poor)
  → Submit → points jodo → if-else status → alert

## Q2 BakeryOrdering (1 screen)
- Table View: 3 sections, 2 items each → row tap → price save + alert
- Slider (1-10) → quantity label + total label

## Q3 TravelGuide (2 screens)
- Segmented Control → reloadData() → table me us category ki jagah
- Row tap → selectedRow = indexPath.row → performSegue("toDetail") → DetailVC me title, location, description

## Q4 CabFareEstimator (1 screen)
- Switch → "Standard" / "Premium" → rideLabel
- Slider 1-50 → distanceLabel
- rates = ["Standard": 12, "Premium": 20] → Calculate → fareLabel

## Q5 MovieBooking (2 screens)  - collection view practice
- Collection View: 4 movies (name + SF Symbol image + show time) in MovieCell
- Movie tap -> selectedRow save -> alert "Confirm Booking" (Cancel / Book)
- Book -> performSegue("toBooking") -> BookingVC me image, name, show time

## Storyboard naam
| Project | Outlets | Actions | Segue / Cell |
|---|---|---|---|
| FeedbackSurvey | nameTextField, phoneTextField · q1Label…q5Label, q1Segment…q5Segment | startSurvey, submitSurvey | toSurvey |
| BakeryOrdering | tableView, quantityLabel, totalLabel, quantitySlider | quantityChanged (UISlider) | ItemCell (Subtitle) |
| TravelGuide | categorySegment, tableView · titleLabel, locationLabel, descLabel | categoryChanged | toDetail · PlaceCell (Subtitle) |
| CabFareEstimator | rideLabel, distanceLabel, distanceSlider, fareLabel | rideChanged, distanceChanged, calculateFare | — |
| MovieBooking | collectionView · cell: movieImage, movieName · movieImage, nameLabel, timeLabel | — | toBooking · cell MovieCell (class MovieCell, Estimate Size None) |
