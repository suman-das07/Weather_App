class AqiResponse {
  final List<AqiData> list;

  AqiResponse({required this.list});

  factory AqiResponse.fromJson(Map<String, dynamic>? json) {
    return AqiResponse(
      list: (json?['list'] as List?)
          ?.map((item) => AqiData.fromJson(item as Map<String, dynamic>?))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
    "list": list.map((e) => e.toJson()).toList(),
  };
}

class AqiData {
  final AqiMain main;

  AqiData({required this.main});

  factory AqiData.fromJson(Map<String, dynamic>? json) {
    return AqiData(
      main: AqiMain.fromJson(json?['main'] as Map<String, dynamic>?),
    );
  }

  Map<String, dynamic> toJson() => {
    "main": main.toJson(),
  };
}

class AqiMain {
  final int aqi;

  AqiMain({required this.aqi});

  factory AqiMain.fromJson(Map<String, dynamic>? json) {
    return AqiMain(
      aqi: json?['aqi'] ?? 0, // default to 0 if null
    );
  }

  Map<String, dynamic> toJson() => {
    "aqi": aqi,
  };
}
