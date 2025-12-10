import 'package:flutter/material.dart';

class BankDetailsPage extends StatefulWidget {
  const BankDetailsPage({super.key});

  static const Color primaryBlue = Color(0xFF2F6DF6);
  static const Color borderGrey = Color(0xFFE0E0E0);
  static const Color textGrey = Color(0xFF757575);
  static const Color labelColor = Color(0xFF000000);

  @override
  State<BankDetailsPage> createState() => _BankDetailsPageState();
}

class _BankDetailsPageState extends State<BankDetailsPage> {
  final TextEditingController holderNameController = TextEditingController(
    text: 'Rahul Mehta',
  );
  final TextEditingController accountNumberController = TextEditingController(
    text: '235478965412',
  );
  final TextEditingController bankNameController = TextEditingController(
    text: 'HDFC Bank',
  );
  final TextEditingController ifscController = TextEditingController(
    text: 'HDFC0001523',
  );

  @override
  void dispose() {
    holderNameController.dispose();
    accountNumberController.dispose();
    bankNameController.dispose();
    ifscController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      appBar: AppBar(
        backgroundColor: BankDetailsPage.primaryBlue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xffFFFFFF)),
          onPressed: () {
            Navigator.of(context).maybePop();
          },
        ),
        title: const Text(
          'Bank Details',
          style: TextStyle(
            color: Color(0xffFFFFFF),
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _inputField('Bank Holder\'s Name', holderNameController),
            _inputField(
              'Account Number',
              accountNumberController,
              keyboardType: TextInputType.number,
            ),
            _inputField('Bank Name', bankNameController),
            _inputField('IFSC Code', ifscController),

            const SizedBox(height: 30),

            Padding(
              padding: EdgeInsets.only(top: 15),
              child: Stack(
                children: [
                  Container(color: Color(0xffFFFFFF), height: 400),
                  Positioned(
                    bottom: 15,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: SizedBox(
                        width: 400,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2F6DF6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () {},
                          child: const Text(
                            'Save Details',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: BankDetailsPage.labelColor,
      ),
    );
  }

  Widget _inputField(
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(label),
          const SizedBox(height: 8),
          Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: BankDetailsPage.borderGrey),
              borderRadius: BorderRadius.circular(6),
            ),
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              decoration: const InputDecoration(border: InputBorder.none),
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
