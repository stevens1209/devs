import { ComponentFixture, TestBed } from '@angular/core/testing';

import { BodegaComponent } from './bodega';

describe('Bodega', () => {
  let component: BodegaComponent;
  let fixture: ComponentFixture<BodegaComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [BodegaComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(BodegaComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
