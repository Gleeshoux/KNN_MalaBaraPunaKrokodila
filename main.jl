#luka glisic pr99/21
using MLBase
using DataFrames
using StatsBase
using CSV
using NearestNeighborModels
using MLJ
import Statistics
import Logging
Logging.disable_logging(Logging.Warn) #ignorise warning

#Program koji razlikuje krokodile i aligatore na osnovu izgleda

data = DataFrame(CSV.File("reptili.csv"))
X = data[!, 2:6]


coerce!(X,
 :webedFeet => Count,
 :Length => Continuous,
 :Weight => Continuous,
 :vShapedJaw => Count,
 :wideUpperJaw => Count,
 )
 
y = categorical(data[!, 1])
 
k = 5
prosecnaTacnost = 0.0
for i in 1:k
 
 brojPogodjenih = 0.0
 
 train, test = partition(eachindex(y), 0.8)
 knnc = KNNClassifier(weights=Inverse())
 knnc_mach = machine(knnc, X, y)
 fit!(knnc_mach, rows=train)
 predicted = predict_mode(knnc_mach, rows=test)
 
 osamdesetPosto = Int64(0.8 * lastindex(X.webedFeet))
 dvadesetPosto = Int64(0.2 * lastindex(X.webedFeet))
 
 for i in 1:lastindex(predicted)
  if predicted[i] == y[i+osamdesetPosto] 
   brojPogodjenih += 1
  end
 end
 
 ukupno = lastindex(predicted)
 println("Broj tacno predvidjenih u $i. k je $brojPogodjenih od ukupno $ukupno")
 procenat = brojPogodjenih / ukupno * 100
 println("Procenast tacno predvidjenih u $i. k je $procenat%")
 global prosecnaTacnost += procenat
 
 
 #simulacija k folda
 for i in 1:lastindex(X.webedFeet)
  if i <= osamdesetPosto
   X.webedFeet[i] = X.webedFeet[i+dvadesetPosto]
   X.Weight[i] = X.Weight[i+dvadesetPosto]
   X.Length[i] = X.Length[i+dvadesetPosto]
   X.vShapedJaw[i] = X.vShapedJaw[i+dvadesetPosto]
   X.wideUpperJaw[i] = X.wideUpperJaw[i+dvadesetPosto]
   y[i] = y[i+dvadesetPosto]
  else
   X.wideUpperJaw[i] = X.wideUpperJaw[i-osamdesetPosto]
   X.Weight[i] = X.Weight[i-osamdesetPosto]
   X.Length[i] = X.Length[i-osamdesetPosto]
   X.vShapedJaw[i] = X.vShapedJaw[i-osamdesetPosto]
   X.webedFeet[i] = X.webedFeet[i-osamdesetPosto]
   y[i] = y[i-osamdesetPosto]
  end
 end
end
 
println("")
prosecnaTacnost /= k
println("prosecna tacnost je $prosecnaTacnost%")
if prosecnaTacnost > 90
 println("Tacnost je jako dobra")
elseif prosecnaTacnost > 80
 println("Tacnost je veoma dobra")
elseif prosecnaTacnost > 70
 println("Tacnost je dosta dobra")
elseif prosecnaTacnost > 50
 println("Tacnost je relativno dobra")
else
 println("Tacnost je losa")
end