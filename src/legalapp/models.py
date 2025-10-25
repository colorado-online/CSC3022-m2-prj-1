"""
Filename: models.py
Title: M2_Prj_1
Description: Secure the CrackedVault Web App
Author: Colorado Online
Student Name: [Enter your full name here]
"""
from legalapp import db 
from flask_login import UserMixin

class User(db.Model, UserMixin):
    __tablename__ = 'Users'
    username = db.Column(db.String(50), primary_key=True)
    password = db.Column(db.String(255), nullable=False)
    role = db.Column(db.String(20), nullable=False)
    created_at = db.Column(db.DateTime)

    def get_id(self):
        return self.username

class Case(db.Model):
    __tablename__ = 'Cases'
    case_id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    client = db.Column(db.String(50), db.ForeignKey('Clients.username'), nullable=False)
    attorney = db.Column(db.String(50), db.ForeignKey('Attorneys.username'), nullable=False)
    case_type = db.Column(db.String(50), nullable=False)
    case_status = db.Column(db.String(20), nullable=False)
    description = db.Column(db.Text)
    created_at = db.Column(db.TIMESTAMP, server_default=db.func.now())
