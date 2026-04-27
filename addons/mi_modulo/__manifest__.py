{
    'name': 'Mi Módulo Personalizado',
    'version': '18.0.1.0.0',
    'category': 'Uncategorized',
    'summary': 'Módulo de ejemplo para desarrollo personalizado',
    'description': """
        Módulo base de ejemplo para el proyecto Odoo.
        Úsalo como plantilla para crear tus propios módulos.
    """,
    'author': 'René Molina',
    'website': 'https://tudominio.com',
    'license': 'LGPL-3',
    'depends': ['base'],
    'data': [
        'security/ir.model.access.csv',
        'views/mi_modelo_views.xml',
    ],
    'demo': [],
    'installable': True,
    'application': True,
    'auto_install': False,
}
