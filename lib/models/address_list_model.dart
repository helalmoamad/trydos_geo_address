class AddressListModel {
  final String status;
  final List<String>? data;

  AddressListModel({
    required this.status,
    required this.data,
  });

  factory AddressListModel.fromJson(Map<String, dynamic> json) =>
      AddressListModel(
        status: json["status"],
        data: json["data"] == null
            ? null
            : List<String>.from(json["data"].map((x) => x)),
      );
}
