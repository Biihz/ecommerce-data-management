from PySide6.QtWidgets import QApplication, QWidget, QVBoxLayout, QLabel, QPushButton, QLineEdit
import sys

def classificar_atendimento(nota):
    if nota >= 90:
        return "Qualidade"
    elif 70 <= nota <= 89:
        return "Neutro"
    else:
        return "Insatisfatório"

class AtendimentoApp(QWidget):
    def __init__(self):
        super().__init__()
        self.setWindowTitle("Classificação de Atendimento")
        self.setGeometry(100, 100, 300, 150)
        
        self.layout = QVBoxLayout()
        
        self.label_instrucao = QLabel("Digite a nota de satisfação (0 a 100):")
        self.layout.addWidget(self.label_instrucao)
        
        self.input_nota = QLineEdit()
        self.layout.addWidget(self.input_nota)
        
        self.botao_classificar = QPushButton("Classificar")
        self.botao_classificar.clicked.connect(self.exibir_classificacao)
        self.layout.addWidget(self.botao_classificar)
        
        self.label_resultado = QLabel("")
        self.layout.addWidget(self.label_resultado)
        
        self.setLayout(self.layout)
    
    def exibir_classificacao(self):
        try:
            nota = int(self.input_nota.text())
            if 0 <= nota <= 100:
                classificacao = classificar_atendimento(nota)
                self.label_resultado.setText(f"Classificação: {classificacao}")
            else:
                self.label_resultado.setText("Erro: A nota deve estar entre 0 e 100.")
        except ValueError:
            self.label_resultado.setText("Erro: Digite um número válido.")

if __name__ == "__main__":
    app = QApplication(sys.argv)
    janela = AtendimentoApp()
    janela.show()
    sys.exit(app.exec())
