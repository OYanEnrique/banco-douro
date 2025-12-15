import 'package:flutter/material.dart';
import 'package:flutter_banco_douro/models/account.dart';
import 'package:flutter_banco_douro/services/account_service.dart';
import 'package:flutter_banco_douro/ui/styles/colors.dart';
import 'package:uuid/uuid.dart';

class AddAccountModal extends StatefulWidget {
  const AddAccountModal({super.key});

  @override
  State<AddAccountModal> createState() => _AddAccountModalState();
}

class _AddAccountModalState extends State<AddAccountModal> {
  String _accountType = "AMBROSIA";

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();

  bool isLoading = false;


  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      padding: EdgeInsets.only(
        left: 32,
        right: 32,
        top: 32,
        bottom: MediaQuery.of(context).viewInsets.bottom + 32,
        ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            Center(
              child: Image.asset(
                "assets/images/icon_add_account.png",
                width: 64,
                ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Adicionar Conta', 
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Preencha os campos abaixo:',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Primeiro Nome',
              ),
        
            ),
            TextFormField(
              controller: _lastNameController,
              decoration: const InputDecoration(
                labelText: 'Último Nome',
              ),
            ),
            SizedBox(height: 16),
            const Text("Tipo da Conta"),
            DropdownButton<String>(
              value: _accountType, 
              isExpanded: true,
              items: [
                DropdownMenuItem(
                  value: "AMBROSIA",
                  child: Text("AMBROSIA"),
                ),
                DropdownMenuItem(
                  value: "CANJICA",
                  child: Text("CANJICA"),
                ),
                DropdownMenuItem(
                  value: "PUDIM",
                  child: Text("PUDIM"),
                ),
                DropdownMenuItem(
                  value: "BRIGADEIRO",
                  child: Text("BRIGADEIRO"),
                ),
              ], 
              onChanged: (valor){
                  if (valor != null){
                    setState(() {
                      _accountType = valor;
                    });
                  }
                }),
            const SizedBox(height: 32),

            Row(
              children:[
                Expanded(
                  child: ElevatedButton(
                    onPressed: (isLoading) ? null : () {
                      onButtonSendClicked();
                    }, 
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(AppColor.orange),
                    ),
                    child: (isLoading) ? 
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      )) : 
                    const Text(
                      'Adicionar',
                      style: TextStyle(
                        color: Colors.black,
                        ),
                      ),                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      onButtonCancelClicked();
                    },  
                    child: const Text(
                      'Cancelar',
                      style: TextStyle(
                        color: Colors.black,
                        ),
                      ),
                    ),
                ),
        
        
            ],
            ),
        
        ],
        ),
      ),
    );
  }
  onButtonCancelClicked(){
    if (!isLoading){
      Navigator.pop(context);
    }
  }
  onButtonSendClicked() async{
    if (!isLoading){
      setState(() {
      isLoading = true;
    });
    String name = _nameController.text;
    String lastName = _lastNameController.text;

    Account account = Account(
      id: const Uuid().v1(), 
      name: name,
      lastName: lastName,
      balance: 0,
      accountType: _accountType,
      );

    await AccountService().addAccount(account);
    closeModal();
    }
  }
  closeModal(){
    Navigator.pop(context);
  }
}