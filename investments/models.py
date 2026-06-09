from django.db import models

class Asset(models.Model):
    ASSET_TYPES = [
        ('STOCK', 'Ação'),
        ('FII', 'Fundo Imobiliário'),
        ('CRYPTO', 'Criptomoeda'),
    ]

    ticker = models.CharField(max_length=10, unique=True)
    name = models.CharField(max_length=100)
    asset_type = models.CharField(max_length=10, choices=ASSET_TYPES, default='STOCK')
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"{self.ticker} - {self.name}"

