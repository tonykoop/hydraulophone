(* Hydraulophone parametric acoustic/hydraulic model.
   All numeric physical inputs are estimates pending measurement, not fabrication authority. *)

ClearAll["Global`*"];

hydraulophoneMetadata = <|
   "instrument" -> "Hydraulophone",
   "packet" -> "V5 L1 concept packet",
   "modelName" -> "Parametric water-jet / resonator relationship model",
   "authority" -> "reference_only",
   "measurementStatus" -> "all physical inputs are estimates pending measurement"
   |>;

waterDensityEstimate = 1000; (* estimate — pending measurement, not fabrication authority *)
waterDynamicViscosityEstimate = 0.001; (* estimate — pending measurement, not fabrication authority *)
dischargeCoefficientEstimate = 0.62; (* estimate — pending measurement, not fabrication authority *)
pressureDropEstimate = 20000; (* estimate — pending measurement, not fabrication authority *)
pressureDropMinEstimate = 2000; (* estimate — pending measurement, not fabrication authority *)
pressureDropMaxEstimate = 60000; (* estimate — pending measurement, not fabrication authority *)
jetDiameterEstimate = 0.0015; (* estimate — pending measurement, not fabrication authority *)
jetDiameterMinEstimate = 0.0005; (* estimate — pending measurement, not fabrication authority *)
jetDiameterMaxEstimate = 0.004; (* estimate — pending measurement, not fabrication authority *)
edgeDistanceEstimate = 0.012; (* estimate — pending measurement, not fabrication authority *)
edgeDistanceMinEstimate = 0.003; (* estimate — pending measurement, not fabrication authority *)
edgeDistanceMaxEstimate = 0.05; (* estimate — pending measurement, not fabrication authority *)
strouhalNumberEstimate = 0.2; (* estimate — pending measurement, not fabrication authority *)
strouhalNumberMinEstimate = 0.1; (* estimate — pending measurement, not fabrication authority *)
strouhalNumberMaxEstimate = 0.35; (* estimate — pending measurement, not fabrication authority *)
speedOfSoundInterceptEstimate = 331.3; (* estimate — pending measurement, not fabrication authority *)
kelvinOffsetEstimate = 273.15; (* estimate — pending measurement, not fabrication authority *)
airTemperatureEstimate = 20; (* estimate — pending measurement, not fabrication authority *)
airTemperatureMinEstimate = 5; (* estimate — pending measurement, not fabrication authority *)
airTemperatureMaxEstimate = 35; (* estimate — pending measurement, not fabrication authority *)
cavityVolumeEstimate = 0.0008; (* estimate — pending measurement, not fabrication authority *)
cavityVolumeMinEstimate = 0.0001; (* estimate — pending measurement, not fabrication authority *)
cavityVolumeMaxEstimate = 0.004; (* estimate — pending measurement, not fabrication authority *)
neckDiameterEstimate = 0.012; (* estimate — pending measurement, not fabrication authority *)
neckDiameterMinEstimate = 0.004; (* estimate — pending measurement, not fabrication authority *)
neckDiameterMaxEstimate = 0.03; (* estimate — pending measurement, not fabrication authority *)
neckLengthEstimate = 0.02; (* estimate — pending measurement, not fabrication authority *)
neckLengthMinEstimate = 0.004; (* estimate — pending measurement, not fabrication authority *)
neckLengthMaxEstimate = 0.08; (* estimate — pending measurement, not fabrication authority *)
openJetCountEstimate = 1; (* estimate — pending measurement, not fabrication authority *)
openJetCountMinEstimate = 1; (* estimate — pending measurement, not fabrication authority *)
openJetCountMaxEstimate = 12; (* estimate — pending measurement, not fabrication authority *)

jetArea[diameterM_] := Pi (diameterM/2)^2;

jetVelocity[pressureDropPa_, fluidDensityKgM3_] :=
  Sqrt[2 pressureDropPa/fluidDensityKgM3];

volumetricFlow[diameterM_, pressureDropPa_, dischargeCoefficient_, fluidDensityKgM3_] :=
  dischargeCoefficient jetArea[diameterM] jetVelocity[pressureDropPa, fluidDensityKgM3];

reynoldsNumber[fluidDensityKgM3_, velocityMS_, diameterM_, dynamicViscosityPaS_] :=
  fluidDensityKgM3 velocityMS diameterM/dynamicViscosityPaS;

strouhalJetFrequency[strouhalNumber_, velocityMS_, edgeDistanceM_] :=
  strouhalNumber velocityMS/edgeDistanceM;

speedOfSoundAir[temperatureC_] :=
  speedOfSoundInterceptEstimate Sqrt[1 + temperatureC/kelvinOffsetEstimate];

helmholtzFrequency[soundSpeedMS_, neckAreaM2_, cavityVolumeM3_, effectiveNeckLengthM_] :=
  (soundSpeedMS/(2 Pi)) Sqrt[neckAreaM2/(cavityVolumeM3 effectiveNeckLengthM)];

hydraulophoneSnapshot[pressureDropPa_, jetDiameterM_, edgeDistanceM_, strouhalNumber_,
   airTemperatureC_, cavityVolumeM3_, neckDiameterM_, neckLengthM_, openJetCount_] :=
 Module[{velocity, perJetFlow, totalFlow, reynolds, jetFreq, soundSpeed, neckArea,
   helmholtzFreq},
  velocity = jetVelocity[pressureDropPa, waterDensityEstimate];
  perJetFlow = volumetricFlow[jetDiameterM, pressureDropPa, dischargeCoefficientEstimate,
    waterDensityEstimate];
  totalFlow = openJetCount perJetFlow;
  reynolds = reynoldsNumber[waterDensityEstimate, velocity, jetDiameterM,
    waterDynamicViscosityEstimate];
  jetFreq = strouhalJetFrequency[strouhalNumber, velocity, edgeDistanceM];
  soundSpeed = speedOfSoundAir[airTemperatureC];
  neckArea = jetArea[neckDiameterM];
  helmholtzFreq = helmholtzFrequency[soundSpeed, neckArea, cavityVolumeM3, neckLengthM];
  <|
   "jetVelocity_m_per_s" -> velocity,
   "perJetFlow_m3_per_s" -> perJetFlow,
   "totalFlow_m3_per_s" -> totalFlow,
   "reynoldsNumber" -> reynolds,
   "strouhalJetFrequency_Hz" -> jetFreq,
   "candidateHelmholtzFrequency_Hz" -> helmholtzFreq,
   "frequencyRatio_strouhal_to_helmholtz" -> jetFreq/helmholtzFreq
   |>
  ];

hydraulophoneModelSummary =
  hydraulophoneSnapshot[pressureDropEstimate, jetDiameterEstimate, edgeDistanceEstimate,
   strouhalNumberEstimate, airTemperatureEstimate, cavityVolumeEstimate,
   neckDiameterEstimate, neckLengthEstimate, openJetCountEstimate];

hydraulophoneExplorer = Manipulate[
 Module[{snapshot = hydraulophoneSnapshot[pressureDropPa, jetDiameterM, edgeDistanceM,
     strouhalNumber, airTemperatureC, cavityVolumeM3, neckDiameterM, neckLengthM,
     openJetCount]},
  Grid[
   {
    {"Hydraulophone model authority", hydraulophoneMetadata["authority"]},
    {"Jet velocity (m/s)", NumberForm[snapshot["jetVelocity_m_per_s"], {8, 3}]},
    {"Per-jet flow (m^3/s)", ScientificForm[snapshot["perJetFlow_m3_per_s"], 4]},
    {"Total open-jet flow (m^3/s)", ScientificForm[snapshot["totalFlow_m3_per_s"], 4]},
    {"Reynolds number", NumberForm[snapshot["reynoldsNumber"], {9, 0}]},
    {"Strouhal jet estimate (Hz)", NumberForm[snapshot["strouhalJetFrequency_Hz"], {8, 2}]},
    {"Candidate Helmholtz estimate (Hz)",
     NumberForm[snapshot["candidateHelmholtzFrequency_Hz"], {8, 2}]},
    {"Frequency ratio", NumberForm[snapshot["frequencyRatio_strouhal_to_helmholtz"], {8, 3}]}
    },
   Alignment -> Left
   ]
  ],
 {{pressureDropPa, pressureDropEstimate, "pressure drop (Pa)"}, pressureDropMinEstimate,
  pressureDropMaxEstimate},
 {{jetDiameterM, jetDiameterEstimate, "jet diameter (m)"}, jetDiameterMinEstimate,
  jetDiameterMaxEstimate},
 {{edgeDistanceM, edgeDistanceEstimate, "jet-to-edge distance (m)"}, edgeDistanceMinEstimate,
  edgeDistanceMaxEstimate},
 {{strouhalNumber, strouhalNumberEstimate, "Strouhal number"}, strouhalNumberMinEstimate,
  strouhalNumberMaxEstimate},
 {{airTemperatureC, airTemperatureEstimate, "air temperature (C)"}, airTemperatureMinEstimate,
  airTemperatureMaxEstimate},
 {{cavityVolumeM3, cavityVolumeEstimate, "cavity volume (m^3)"}, cavityVolumeMinEstimate,
  cavityVolumeMaxEstimate},
 {{neckDiameterM, neckDiameterEstimate, "neck diameter (m)"}, neckDiameterMinEstimate,
  neckDiameterMaxEstimate},
 {{neckLengthM, neckLengthEstimate, "neck length (m)"}, neckLengthMinEstimate,
  neckLengthMaxEstimate},
 {{openJetCount, openJetCountEstimate, "open jets"}, openJetCountMinEstimate,
  openJetCountMaxEstimate, 1},
 ControlPlacement -> Left,
 SaveDefinitions -> True
 ]
