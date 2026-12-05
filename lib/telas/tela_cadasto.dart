import 'package:flutter/material.dart';
import 'package:tabalho01/telas/tela_principal.dart';

import 'package:tabalho01/widgets/campo_texto.dart';

class TelaCadastro extends StatelessWidget {
  const TelaCadastro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  children: [
                    const Text(
                      'Criar Conta',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),

                    const Text(
                      'informe seus dados para criar sua conta ',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),

                    const CampoTexto(
                      titulo: 'Digite seu e-mail',
                      dica: 'E-mail',
                      icone: Icons.email_outlined,
                    ),

                    const SizedBox(height: 20),

                    const CampoTexto(
                      titulo: 'Crie sua senha ',
                      dica: 'Crie sua senha ',
                      icone: Icons.lock,
                    ),

                    const SizedBox(height: 20),

                    const CampoTexto(
                      titulo: 'Confirme a senha  ',
                      dica: 'Confirme a senha ',
                      icone: Icons.lock,
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TelaPrincipal(),
                            ),
                          );
                        },

                        icon: const Icon(Icons.login),
                        label: const Text(
                          'Criar conta ',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
