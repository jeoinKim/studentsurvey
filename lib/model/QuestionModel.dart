/// id : "123"
/// type : "navigable"
/// rules : [{"type":"conditional","triggerStepIdentifier":{"id":"7"},"values":{"Yes":"2","No":"8"}},{"type":"direct","triggerStepIdentifier":{"id":"1"},"destinationStepIdentifier":{"id":"3"}},{"type":"conditional","triggerStepIdentifier":{"id":"6"},"values":{"Penicillin":"7","Penicillin,Latex":"7","Penicillin,Latex,Pet":"11","Penicillin,Latex,Pet,Pollen":"11","Penicillin,Pet":"11","Penicillin,Pet,Pollen":"11","Penicillin,Pollen":"7","Latex":"7","Latex,Pet":"11","Latex,Pet,Pollen":"11","Latex,Pollen":"7","Pet":"11","Pet,Pollen":"11","Pollen":"7"}},{"type":"direct","triggerStepIdentifier":{"id":"11"},"destinationStepIdentifier":{"id":"7"}}]
/// steps : [{"stepIdentifier":{"id":"1"},"type":"intro","title":"Wㅗㅓ호ㅓ호ㅓelcome to the\nQuickBird Studios\nHealth Survey","text":"Get ready for a bunch of super random questions!","buttonText":"Let's go!"},{"stepIdentifier":{"id":"2"},"type":"question","title":"How old are you?","answerFormat":{"type":"integer","defaultValue":25,"hint":"Please enter your age"}},{"stepIdentifier":{"id":"3"},"type":"question","title":"Medication?","text":"Are you using any medication","answerFormat":{"type":"bool","positiveAnswer":"Yes","negativeAnswer":"No","result":"POSITIVE"}},{"stepIdentifier":{"id":"4"},"type":"question","title":"Tell us about you","text":"Tell us about yourself and why you want to improve your health.","answerFormat":{"type":"text","maxLines":5,"validationRegEx":"^(?!\\s*\\$).+"}},{"stepIdentifier":{"id":"5"},"type":"question","title":"Select your body type","answerFormat":{"type":"scale","step":1,"minimumValue":1,"maximumValue":5,"defaultValue":3,"minimumValueDescription":"1","maximumValueDescription":"5"}},{"stepIdentifier":{"id":"6"},"type":"question","title":"Known allergies","answerFormat":{"type":"multiple","textChoices":[{"text":"Penicillin","value":"Penicillin"},{"text":"Latex","value":"Latex"},{"text":"Pet","value":"Pet"},{"text":"Pollen","value":"Pollen"}]}},{"stepIdentifier":{"id":"7"},"type":"question","title":"Done?","text":"We are done, do you mind to tell us more about yourself?","answerFormat":{"type":"single","textChoices":[{"text":"Yes","value":"Yes"},{"text":"No","value":"No"}]}},{"stepIdentifier":{"id":"8"},"type":"question","title":"When did you wake up?","answerFormat":{"type":"time","defaultValue":{"hour":12,"minute":0}}},{"stepIdentifier":{"id":"9"},"type":"question","title":"When was your last holiday?","answerFormat":{"type":"date","minDate":"2015-06-25T04:08:16Z","maxDate":"2025-06-25T04:08:16Z","defaultDate":"2021-06-25T04:08:16Z"}},{"stepIdentifier":{"id":"10"},"type":"completion","text":"Thanks for taking the survey, we will contact you soon!","title":"Done!","buttonText":"Restart"},{"stepIdentifier":{"id":"11"},"type":"question","title":"Pets","text":"What type of pet(s) do you have?","answerFormat":{"type":"multiple","textChoices":[{"text":"Dog","value":"Dog"},{"text":"Cat","value":"Cat"},{"text":"Fish","value":"Fish"},{"text":"Small Animal","value":"Small Animal"}]}}]

class QuestionModel {
  QuestionModel({
      String? id, 
      String? type, 
      List<Rules>? rules,
      List<Steps>? steps,}){
    _id = id;
    _type = type;
    _rules = rules;
    _steps = steps;
}

  QuestionModel.fromJson(dynamic json) {
    _id = json['id'];
    _type = json['type'];
    if (json['rules'] != null) {
      _rules = [];
      json['rules'].forEach((v) {
        _rules?.add(Rules.fromJson(v));
      });
    }
    if (json['steps'] != null) {
      _steps = [];
      json['steps'].forEach((v) {
        _steps?.add(Steps.fromJson(v));
      });
    }
  }
  String? _id;
  String? _type;
  List<Rules>? _rules;
  List<Steps>? _steps;
QuestionModel copyWith({  String? id,
  String? type,
  List<Rules>? rules,
  List<Steps>? steps,
}) => QuestionModel(  id: id ?? _id,
  type: type ?? _type,
  rules: rules ?? _rules,
  steps: steps ?? _steps,
);
  String? get id => _id;
  String? get type => _type;
  List<Rules>? get rules => _rules;
  List<Steps>? get steps => _steps;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['type'] = _type;
    if (_rules != null) {
      map['rules'] = _rules?.map((v) => v.toJson()).toList();
    }
    if (_steps != null) {
      map['steps'] = _steps?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// stepIdentifier : {"id":"1"}
/// type : "intro"
/// title : "Wㅗㅓ호ㅓ호ㅓelcome to the\nQuickBird Studios\nHealth Survey"
/// text : "Get ready for a bunch of super random questions!"
/// buttonText : "Let's go!"

class Steps {
  Steps({
      StepIdentifier? stepIdentifier,
      String? type,
      String? title,
      String? text,
      String? buttonText,
      AnswerFormat? answerFormat,}){
    _stepIdentifier = stepIdentifier;
    _type = type;
    _title = title;
    _text = text;
    _buttonText = buttonText;
    _answerFormat = answerFormat;
}

  Steps.fromJson(dynamic json) {
    _stepIdentifier = json['stepIdentifier'] != null ? StepIdentifier.fromJson(json['stepIdentifier']) : null;
    _type = json['type'];
    _title = json['title'];
    _text = json['text'];
    _buttonText = json['buttonText'];
    _answerFormat = json['answerFormat'] != null ? AnswerFormat.fromJson(json['answerFormat']) : null;

  }
  StepIdentifier? _stepIdentifier;
  String? _type;
  String? _title;
  String? _text;
  String? _buttonText;
  AnswerFormat? _answerFormat;
Steps copyWith({  StepIdentifier? stepIdentifier,
  String? type,
  String? title,
  String? text,
  String? buttonText,
  AnswerFormat? answerFormat,
}) => Steps(  stepIdentifier: stepIdentifier ?? _stepIdentifier,
  type: type ?? _type,
  title: title ?? _title,
  text: text ?? _text,
  buttonText: buttonText ?? _buttonText,
  answerFormat: answerFormat ?? _answerFormat,
);
  StepIdentifier? get stepIdentifier => _stepIdentifier;
  String? get type => _type;
  String? get title => _title;
  String? get text => _text;
  String? get buttonText => _buttonText;
  AnswerFormat? get answerFormat => _answerFormat;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_stepIdentifier != null) {
      map['stepIdentifier'] = _stepIdentifier?.toJson();
    }
    map['type'] = _type;
    map['title'] = _title;
    map['text'] = _text;
    map['buttonText'] = _buttonText;

    if (_answerFormat != null) {
      map['answerFormat'] = _answerFormat?.toJson();
    }
    return map;
  }

}

class AnswerFormat {
  AnswerFormat({
    String? type,
    int? maxLines,
    String? validationRegEx,
    String? hint,}){
    _type = type;
    _maxLines = maxLines;
    _validationRegEx = validationRegEx;
    _hint = hint;
  }

  AnswerFormat.fromJson(dynamic json) {
    _type = json['type'];
    _maxLines = json['maxLines'];
    _validationRegEx = json['validationRegEx'];
    _hint = json['hint'];
  }
  String? _type;
  int? _maxLines;
  String? _validationRegEx;
  String? _hint;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['type'] = _type;
    map['maxLines'] = _maxLines;
    map['validationRegEx'] = _validationRegEx;
    map['hint'] = _hint;
    return map;
  }
  getHint(){
    return _hint;
  }
}

/// id : "1"

class StepIdentifier {
  StepIdentifier({
      String? id,}){
    _id = id;
}

  StepIdentifier.fromJson(dynamic json) {
    _id = json['id'];
  }
  String? _id;
StepIdentifier copyWith({  String? id,
}) => StepIdentifier(  id: id ?? _id,
);
  String? get id => _id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    return map;
  }

}

/// type : "conditional"
/// triggerStepIdentifier : {"id":"7"}
/// values : {"Yes":"2","No":"8"}

class Rules {
  Rules({
      String? type, 
      TriggerStepIdentifier? triggerStepIdentifier, 
      Values? values,}){
    _type = type;
    _triggerStepIdentifier = triggerStepIdentifier;
    _values = values;
}

  Rules.fromJson(dynamic json) {
    _type = json['type'];
    _triggerStepIdentifier = json['triggerStepIdentifier'] != null ? TriggerStepIdentifier.fromJson(json['triggerStepIdentifier']) : null;
    _values = json['values'] != null ? Values.fromJson(json['values']) : null;
  }
  String? _type;
  TriggerStepIdentifier? _triggerStepIdentifier;
  Values? _values;
Rules copyWith({  String? type,
  TriggerStepIdentifier? triggerStepIdentifier,
  Values? values,
}) => Rules(  type: type ?? _type,
  triggerStepIdentifier: triggerStepIdentifier ?? _triggerStepIdentifier,
  values: values ?? _values,
);
  String? get type => _type;
  TriggerStepIdentifier? get triggerStepIdentifier => _triggerStepIdentifier;
  Values? get values => _values;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['type'] = _type;
    if (_triggerStepIdentifier != null) {
      map['triggerStepIdentifier'] = _triggerStepIdentifier?.toJson();
    }
    if (_values != null) {
      map['values'] = _values?.toJson();
    }
    return map;
  }

}

/// Yes : "2"
/// No : "8"

class Values {
  Values({
      String? yes, 
      String? no,}){
    _yes = yes;
    _no = no;
}

  Values.fromJson(dynamic json) {
    _yes = json['Yes'];
    _no = json['No'];
  }
  String? _yes;
  String? _no;
Values copyWith({  String? yes,
  String? no,
}) => Values(  yes: yes ?? _yes,
  no: no ?? _no,
);
  String? get yes => _yes;
  String? get no => _no;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Yes'] = _yes;
    map['No'] = _no;
    return map;
  }

}

/// id : "7"

class TriggerStepIdentifier {
  TriggerStepIdentifier({
      String? id,}){
    _id = id;
}

  TriggerStepIdentifier.fromJson(dynamic json) {
    _id = json['id'];
  }
  String? _id;
TriggerStepIdentifier copyWith({  String? id,
}) => TriggerStepIdentifier(  id: id ?? _id,
);
  String? get id => _id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    return map;
  }

}