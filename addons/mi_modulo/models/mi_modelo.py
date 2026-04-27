from odoo import models, fields, api


class MiModelo(models.Model):
    """Modelo de ejemplo para desarrollo personalizado."""

    _name = 'mi.modelo'
    _description = 'Mi Modelo de Ejemplo'
    _order = 'name asc'

    name = fields.Char(
        string='Nombre',
        required=True,
        help='Nombre del registro',
    )
    description = fields.Text(
        string='Descripción',
        help='Descripción detallada del registro',
    )
    active = fields.Boolean(
        string='Activo',
        default=True,
        help='Indica si el registro está activo',
    )
    date = fields.Date(
        string='Fecha',
        default=fields.Date.context_today,
        help='Fecha del registro',
    )
    state = fields.Selection(
        selection=[
            ('draft', 'Borrador'),
            ('confirmed', 'Confirmado'),
            ('done', 'Hecho'),
            ('cancelled', 'Cancelado'),
        ],
        string='Estado',
        default='draft',
        required=True,
        help='Estado actual del registro',
    )

    def action_confirm(self):
        """Confirmar el registro."""
        self.write({'state': 'confirmed'})

    def action_done(self):
        """Marcar como hecho."""
        self.write({'state': 'done'})

    def action_cancel(self):
        """Cancelar el registro."""
        self.write({'state': 'cancelled'})

    def action_draft(self):
        """Volver a borrador."""
        self.write({'state': 'draft'})
