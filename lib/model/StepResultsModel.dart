class StepResultsModel {
  List<ResultsModel>? resultsModel;
  String? endDate;
  String? finishReason;
  Id? id;
  String? startDate;

  StepResultsModel(
      {this.resultsModel, this.endDate, this.finishReason, this.id, this.startDate});

  StepResultsModel.fromJson(Map<String, dynamic> json) {
    if (json['results'] != null) {
      resultsModel = <ResultsModel>[];
      json['results'].forEach((v) {
        resultsModel!.add(new ResultsModel.fromJson(v));
      });
    }
    endDate = json['endDate'];
    finishReason = json['finishReason'];
    id = json['id'] != null ? new Id.fromJson(json['id']) : null;
    startDate = json['startDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.resultsModel != null) {
      data['results'] = this.resultsModel!.map((v) => v.toJson()).toList();
    }
    data['endDate'] = this.endDate;
    data['finishReason'] = this.finishReason;
    if (this.id != null) {
      data['id'] = this.id!.toJson();
    }
    data['startDate'] = this.startDate;
    return data;
  }
}

class ResultsModel {
  String? endDate;
  List<Results>? results;
  Id? id;
  String? startDate;

  ResultsModel({this.endDate, this.results, this.id, this.startDate});

  ResultsModel.fromJson(Map<String, dynamic> json) {
    endDate = json['endDate'];
    if (json['results'] != null) {
      results = <Results>[];
      json['results'].forEach((v) {
        results!.add(new Results.fromJson(v));
      });
    }
    id = json['id'] != null ? new Id.fromJson(json['id']) : null;
    startDate = json['startDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['endDate'] = this.endDate;
    if (this.results != null) {
      data['results'] = this.results!.map((v) => v.toJson()).toList();
    }
    if (this.id != null) {
      data['id'] = this.id!.toJson();
    }
    data['startDate'] = this.startDate;
    return data;
  }
}

class Results {
  String? startDate;
  String? endDate;
  Id? id;
  String? type;
  String? result;
  String? valueIdentifier;

  Results(
      {this.startDate,
        this.endDate,
        this.id,
        this.type,
        this.result,
        this.valueIdentifier});

  Results.fromJson(Map<String, dynamic> json) {
    startDate = json['startDate'];
    endDate = json['endDate'];
    id = json['id'] != null ? new Id.fromJson(json['id']) : null;
    type = json['type'];
    result = json['result'];
    valueIdentifier = json['valueIdentifier'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    if (this.id != null) {
      data['id'] = this.id!.toJson();
    }
    data['type'] = this.type;
    data['result'] = this.result;
    data['valueIdentifier'] = this.valueIdentifier;
    return data;
  }
}

class Id {
  String? id;

  Id({this.id});

  Id.fromJson(Map<String, dynamic> json) {
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    return data;
  }
}
